<#
  Lanzador de tandas en paralelo (Método Cantú). Lee la cola (tandas\cola.json), toma los trabajos de UN lote y los
  corre con Claude Code en modo no interactivo (claude -p), varios a la vez, cada uno en su propio git worktree.
  Respeta las dependencias: un trabajo arranca solo cuando todos los de su «depende_de» dijeron LISTO.
  Paga con la suscripción de la cuenta que elijas. No usa llave de API: la quita de esta ventana.

  Uso, desde la carpeta de aiw-console:
    powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote claves-ij -Probar
    powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote claves-ij -Cuenta pato -Max 8
    powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote claves-ij -Cuenta chris -Continuar
    powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote claves-ij -Estado

  Parámetros:
    -Lote       el lote de la cola que se corre (el campo «lote» de cada trabajo)
    -Cuenta     pato (por omisión: usa $HOME\.claude-pato), chris (la carpeta normal de Claude Code) o api (los créditos
                de API de la organización: la llave va en $env:ANTHROPIC_API_KEY de esta ventana o en el fichero
                $HOME\.llave-anthropic-api; ahí el USD de -Estado es dinero de verdad, y conviene -TopeTotal)
    -Max        cuántas sesiones a la vez (por omisión 6)
    -Continuar  sigue un lote que ya corrió: lo LISTO no se repite y lo cortado sigue desde su reporte
    -Probar     solo enseña qué correría y en qué orden; no gasta nada
    -Estado     enseña cómo va el lote (se puede correr en otra ventana mientras trabaja)
    -Solo       ids separados por coma: corre solo esos trabajos del lote
    -SinPreguntar  no pide el SI de la cuenta (para lanzarlo desde otra sesión, sin nadie frente a la PC)
    -TopeTotal  USD equivalentes para TODO el lote (lo de corridas anteriores también cuenta). Antes de arrancar cada
                trabajo suma lo gastado y le agrega lo que costó el trabajo más caro hasta ahora (o su «estimado_usd»);
                si no cabe, no lo arranca y se detiene limpio: ningún trabajo queda a la mitad. 0 = sin tope total.

  Dónde queda todo (fuera de los repos, en la carpeta Metodo_Cantu):
    _tandas\<lote>\<id>\                 el worktree de cada trabajo
    _tandas\registro\<lote>\estado.json  el estado de cada trabajo (lo lee -Estado y la consola)
    _tandas\registro\<lote>\<id>.md      el reporte de cada trabajo (su primer renglón dice RESULTADO)
    _tandas\registro\<lote>\avance.log   una línea por cada cosa que pasa
    _tandas\registro\<lote>\costos.csv   minutos y equivalente en dólares de cada sesión
#>
param(
  [Parameter(Mandatory = $true)][string]$Lote,
  [ValidateSet('pato', 'chris', 'api')][string]$Cuenta = 'pato',
  [int]$Max = 6,
  [switch]$Continuar,
  [switch]$Probar,
  [switch]$Estado,
  [string]$Solo = '',
  [double]$TopeTotal = 0,
  [switch]$SinPreguntar
)

$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$OutputEncoding = [Text.Encoding]::UTF8
$env:PYTHONUTF8 = '1'
$inv = [Globalization.CultureInfo]::InvariantCulture

$aqui = $PSScriptRoot
$aiw = (Resolve-Path (Join-Path $aqui '..')).Path
$ws = Split-Path $aiw -Parent
$mc = Join-Path $ws 'Metodo_Cantu'
$base = Join-Path $mc '_tandas'
$reg = Join-Path (Join-Path $base 'registro') $Lote
$archEstado = Join-Path $reg 'estado.json'
$log = Join-Path $reg 'avance.log'
$costos = Join-Path $reg 'costos.csv'

function Alto([string]$m) { Write-Host $m -ForegroundColor Red; exit 1 }
function Bien([string]$m) { Write-Host $m -ForegroundColor Green }
function Ojo([string]$m) { Write-Host $m -ForegroundColor Yellow }
function Hora { Get-Date -Format 'HH:mm' }
function Anota([string]$m) {
  $l = "[{0}] {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $m
  Add-Content -Path $log -Value $l -Encoding UTF8
}
function PrimerRenglon([string]$r) {
  if (-not (Test-Path $r)) { return '' }
  $l = Get-Content $r -Encoding UTF8 -TotalCount 1
  return ([string]$l).Trim([char]0xFEFF).Trim()
}

# ---------------------------------------------------------------- la cola y el lote
$archCola = Join-Path $aqui 'cola.json'
if (-not (Test-Path $archCola)) { Alto "No encuentro la cola en $archCola. ¿Hiciste git pull en aiw-console?" }
$cola = Get-Content $archCola -Raw -Encoding UTF8 | ConvertFrom-Json
$trabajos = @($cola.trabajos | Where-Object { $_.lote -eq $Lote })
if ($trabajos.Count -eq 0) {
  $lotes = (@($cola.trabajos | ForEach-Object { $_.lote }) | Sort-Object -Unique) -join ', '
  Alto "No hay trabajos del lote «$Lote» en la cola. Los lotes que hay: $lotes"
}
$porId = @{}
foreach ($t in $trabajos) { $porId[$t.id] = $t }
$soloIds = @()
if ($Solo) { $soloIds = @($Solo.Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ }) }

New-Item -ItemType Directory -Force $reg | Out-Null

# El estado: un renglón por trabajo. Lo LISTO se queda LISTO aunque se vuelva a correr el lote.
$est = @{}
if (Test-Path $archEstado) {
  $prev = Get-Content $archEstado -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($p in $prev.trabajos) { $est[$p.id] = $p }
}
function Guarda {
  $lista = @()
  foreach ($t in $trabajos) { if ($est.ContainsKey($t.id)) { $lista += $est[$t.id] } }
  $o = [ordered]@{ lote = $Lote; actualizado = (Get-Date -Format 's'); cuenta = $Cuenta; max = $Max; trabajos = $lista }
  $tmp = "$archEstado.tmp"
  ($o | ConvertTo-Json -Depth 6) | Out-File $tmp -Encoding UTF8
  Move-Item -Force $tmp $archEstado
}
function Nuevo($t) {
  [pscustomobject][ordered]@{ id = $t.id; estado = 'pendiente'; resultado = ''; inicio = ''; fin = ''; minutos = 0;
    costo_usd = 0; sesion = ''; cuenta = ''; intentos = 0 }
}
foreach ($t in $trabajos) { if (-not $est.ContainsKey($t.id)) { $est[$t.id] = Nuevo $t } }

# Una dependencia «otro-lote/id» se lee del estado de ese otro lote.
function EstadoDe([string]$dep) {
  if ($dep -match '^([^/]+)/(.+)$') {
    $f = Join-Path (Join-Path (Join-Path $base 'registro') $Matches[1]) 'estado.json'
    if (-not (Test-Path $f)) { return 'pendiente' }
    $o = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json
    $x = @($o.trabajos | Where-Object { $_.id -eq $Matches[2] })
    if ($x.Count -eq 0) { return 'pendiente' }
    return [string]$x[0].estado
  }
  if ($est.ContainsKey($dep)) { return [string]$est[$dep].estado }
  return 'pendiente'
}
foreach ($t in $trabajos) {
  foreach ($d in @($t.depende_de)) {
    if ($d -and ($d -notmatch '/') -and -not $porId.ContainsKey($d)) { Alto "El trabajo $($t.id) depende de «$d», que no está en el lote." }
  }
}

# Por qué un trabajo no lo corre este lanzador (vacío = sí lo corre).
function NoSeCorre($t) {
  if ($soloIds.Count -gt 0 -and ($soloIds -notcontains $t.id)) { return 'fuera de -Solo' }
  if ($t.tipo -eq 'humano') { return 'es tuyo' }
  if ($t.tipo -eq 'externo') { return 'lo lleva otro lanzador' }
  if ($t.atencion -eq 'ATTENDED') { return 'no empieza sin ti' }
  if ($t.PSObject.Properties.Name -contains 'aprobado' -and -not $t.aprobado) { return 'espera tu sí' }
  if ($t.PSObject.Properties.Name -contains 'estado_cola' -and $t.estado_cola -eq 'por-escribir') { return 'sus instrucciones no están escritas' }
  return ''
}

# Lo que costaron de verdad las sesiones de este lote que corrieron con -Cuenta api (sale de costos.csv). Con -Cuenta api,
# -TopeTotal cuenta solo esto: lo que corrió antes con una suscripción no se pagó y no debe comerse el tope de los créditos.
function GastoApi {
  if (-not (Test-Path $costos)) { return 0.0 }
  $g = 0.0
  foreach ($f in @(Import-Csv $costos -Delimiter ';' -Encoding UTF8)) {
    if ([string]$f.cuenta -like 'api*') { $g += [double]::Parse(([string]$f.costo_usd), $inv) }
  }
  return $g
}

# ---------------------------------------------------------------- -Estado: solo enseñar
function Tabla {
  Write-Host ''
  Write-Host ("Lote {0} · {1}" -f $Lote, (Get-Date -Format 'yyyy-MM-dd HH:mm')) -ForegroundColor Cyan
  foreach ($t in $trabajos) {
    $e = $est[$t.id]; $por = NoSeCorre $t
    $txt = [string]$e.estado; if ($por -and $e.estado -eq 'pendiente') { $txt = "no lo corro ($por)" }
    $col = 'Gray'
    switch -Regex ($e.estado) { '^listo' { $col = 'Green' } '^corriendo' { $col = 'Cyan' } 'detenido|limite|fallo|bloqueado' { $col = 'Yellow' } }
    $extra = ''; if ($e.minutos) { $extra = (" · {0} min" -f $e.minutos) }
    if ($e.costo_usd) { $extra += (" · {0:N2} USD" -f [double]$e.costo_usd) }
    Write-Host ("  {0,-22} {1,-34} {2}{3}" -f $t.id, $txt, ([string]$e.resultado).Replace('RESULTADO: ', ''), $extra) -ForegroundColor $col
  }
  # el gasto del lote (claridad-17dic, Chris: «cómo podemos monitorear que no se pase de gasto»)
  $g = 0.0; foreach ($t in $trabajos) { $g += [double]$est[$t.id].costo_usd }
  $de = ''; if ($TopeTotal -gt 0) { $de = (" de un tope total de {0:N2}" -f $TopeTotal) }
  Write-Host ("  Gastado en este lote: {0:N2} USD equivalentes{1} (una sesión que sigue corriendo se suma al terminar)." -f $g, $de) -ForegroundColor Cyan
  $ga = GastoApi
  if ($ga -gt 0) { Write-Host ("  De eso, pagado con los créditos de API (dinero de verdad): {0:N2} USD." -f $ga) -ForegroundColor Cyan }
}
if ($Estado) { Tabla; exit 0 }

# ---------------------------------------------------------------- -Continuar o un lote nuevo
$yaCorrio = @($est.Values | Where-Object { $_.estado -ne 'pendiente' }).Count -gt 0
if ($yaCorrio -and -not $Continuar -and -not $Probar) {
  Tabla
  Alto "Este lote ya corrió (arriba cómo va). Para seguirlo, corre lo mismo con -Continuar."
}
if ($Continuar) {
  foreach ($e in $est.Values) {
    if ($e.estado -match '^(corriendo|detenido|limite|fallo|bloqueado)$') { $e.estado = 'pendiente'; $e | Add-Member -Force NoteProperty reanudar $true }
  }
}

# ---------------------------------------------------------------- -Probar: el orden, sin gastar
function Orden {
  $hecho = @{}; foreach ($t in $trabajos) { if ($est[$t.id].estado -match '^listo') { $hecho[$t.id] = $true } }
  $olas = @(); $quedan = @($trabajos | Where-Object { -not $hecho.ContainsKey($_.id) -and -not (NoSeCorre $_) })
  while ($quedan.Count -gt 0) {
    $ola = @($quedan | Where-Object {
        $ok = $true
        foreach ($d in @($_.depende_de)) { if ($d -and ($d -notmatch '/') -and -not $hecho.ContainsKey($d)) { $ok = $false } }
        $ok })
    if ($ola.Count -eq 0) { break }
    $olas += , $ola; foreach ($t in $ola) { $hecho[$t.id] = $true }
    $quedan = @($quedan | Where-Object { -not $hecho.ContainsKey($_.id) })
  }
  return , $olas
}
if ($Probar) {
  $olas = Orden; $i = 0
  Write-Host ''
  Write-Host "Lote $Lote, con hasta $Max sesiones a la vez y la cuenta ${Cuenta}:" -ForegroundColor Cyan
  foreach ($ola in $olas) {
    $i++; Write-Host ("  Ola {0} ({1} en paralelo):" -f $i, $ola.Count)
    foreach ($t in $ola) { $m = 'opus'; if ($t.modelo) { $m = [string]$t.modelo }; Write-Host ("    {0,-18} {1,-17} {2}" -f $t.id, $m, $t.titulo) }
  }
  foreach ($t in $trabajos) { $p = NoSeCorre $t; if ($p) { Ojo ("  No lo corro: {0} ({1})" -f $t.id, $p) } }
  foreach ($t in $trabajos) { foreach ($d in @($t.depende_de)) { if ($d -match '/' -and ((EstadoDe $d) -notmatch '^listo')) { Ojo ("  {0} espera a {1}, de otro lote: este lanzador se queda esperándolo." -f $t.id, $d) } } }
  exit 0
}

# ---------------------------------------------------------------- la cuenta (sin llave de API, salvo -Cuenta api)
# -Cuenta api (Chris, 17-dic: los 200 USD de API de la organización): la llave sale de esta ventana o de un fichero que
# solo vive en la PC; nunca se escribe en el registro ni en git. Las sesiones usan su propia carpeta de Claude Code.
$llave = ''
if ($Cuenta -eq 'api') {
  $llave = [string]$env:ANTHROPIC_API_KEY
  $fLlave = Join-Path $HOME '.llave-anthropic-api'
  if (-not $llave -and (Test-Path $fLlave)) { $llave = ([string](Get-Content $fLlave -Raw)).Trim() }
  if (-not $llave) { Alto "Con -Cuenta api falta la llave: ponla en esta ventana con `$env:ANTHROPIC_API_KEY = '...' o en $fLlave." }
}
Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue
Remove-Item Env:ANTHROPIC_AUTH_TOKEN -ErrorAction SilentlyContinue
if ($Cuenta -eq 'pato') { $env:CLAUDE_CONFIG_DIR = Join-Path $HOME '.claude-pato' }
elseif ($Cuenta -eq 'api') { $env:CLAUDE_CONFIG_DIR = Join-Path $HOME '.claude-api'; $env:ANTHROPIC_API_KEY = $llave }
else { Remove-Item Env:CLAUDE_CONFIG_DIR -ErrorAction SilentlyContinue }
$cfg = [string]$env:CLAUDE_CONFIG_DIR
foreach ($c in @('claude', 'git')) { if (-not (Get-Command $c -ErrorAction SilentlyContinue)) { Alto "No encuentro «$c» en esta PC." } }
$conf = Join-Path $HOME '.claude.json'; if ($cfg) { $conf = Join-Path $cfg '.claude.json' }
$correo = ''
if (Test-Path $conf) { $txt = Get-Content $conf -Raw -Encoding UTF8; if ($txt -match '"emailAddress"\s*:\s*"([^"]+)"') { $correo = $Matches[1] } }
Write-Host ''
if ($Cuenta -eq 'api') { $correo = 'creditos-api'; Write-Host 'Las sesiones van a usar los créditos de API de la organización: es dinero de verdad.' -ForegroundColor Cyan }
elseif ($correo) { Write-Host "Las sesiones van a usar la cuenta: $correo" -ForegroundColor Cyan }
else { Ojo "No pude ver la cuenta de Claude Code en $conf. Si nunca entraste con ella, corre «claude», entra, y sal con /exit." }
if ($SinPreguntar) { $si = 'SI'; Write-Host 'Sin preguntar (-SinPreguntar): se usa esa cuenta.' } else { $si = Read-Host 'Si es la cuenta que quieres gastar, escribe SI' }
if ($si.Trim().ToUpper() -ne 'SI') { Alto 'No lancé nada.' }
if ($Cuenta -eq 'api') { Write-Host 'Probando la llave de API (gasta centavos)...' } else { Write-Host 'Probando la suscripción (gasta muy poco)...' }
# Se prueba una vez cada modelo que pide el lote (por ejemplo Fable), para no arrancar trabajos que van a fallar.
$modelos = @('opus') + @($trabajos | Where-Object { $_.modelo -and -not (NoSeCorre $_) } | ForEach-Object { [string]$_.modelo })
foreach ($m in @($modelos | Sort-Object -Unique)) {
  $prueba = (& claude -p 'Responde solo con la palabra listo.' --model $m --max-budget-usd 1 --output-format json | Out-String)
  $okP = $false; try { $okP = -not ($prueba | ConvertFrom-Json).is_error } catch { }
  if (-not $okP) { Write-Host $prueba; Alto "La prueba con el modelo $m falló (arriba). Si dice que llegó a su límite, corre con la otra cuenta: -Cuenta chris o -Cuenta pato." }
}
if ($Cuenta -eq 'api') { Bien 'Llave lista.' } else { Bien 'Suscripción lista.' }
$firma = ("$Cuenta $correo").Trim()

# ---------------------------------------------------------------- lo que pueden usar las sesiones
$permitidas = @(
  'Read', 'Edit', 'Write', 'Glob', 'Grep', 'Agent', 'Task',
  'Bash(python *)', 'Bash(py *)', 'Bash(python3 *)', 'Bash(xelatex *)', 'Bash(node *)', 'Bash(npm *)',
  'Bash(git add *)', 'Bash(git commit *)', 'Bash(git push -u origin tanda/*)', 'Bash(git push origin tanda/*)',
  'Bash(git merge *)', 'Bash(git status*)', 'Bash(git diff*)', 'Bash(git log*)', 'Bash(git show*)', 'Bash(git restore *)',
  'Bash(git branch*)', 'Bash(git rev-parse*)', 'Bash(ls *)', 'Bash(cat *)', 'Bash(head *)', 'Bash(tail *)', 'Bash(wc *)',
  'Bash(grep *)', 'Bash(find *)', 'Bash(diff *)', 'Bash(cd *)', 'Bash(mkdir *)', 'Bash(cp *)', 'Bash(echo *)', 'Bash(date *)',
  'PowerShell(python *)', 'PowerShell(py *)', 'PowerShell(xelatex *)', 'PowerShell(node *)', 'PowerShell(git add *)',
  'PowerShell(git commit *)', 'PowerShell(git push -u origin tanda/*)', 'PowerShell(git merge *)', 'PowerShell(git status*)',
  'PowerShell(git diff*)', 'PowerShell(git log*)', 'PowerShell(git restore *)', 'PowerShell(Get-ChildItem *)',
  'PowerShell(Get-Content *)', 'PowerShell(Test-Path *)', 'PowerShell(Select-String *)', 'PowerShell(Set-Location *)',
  'PowerShell(New-Item *)', 'PowerShell(Copy-Item *)'
) -join ','
$prohibidas = @(
  'Bash(git push origin main*)', 'Bash(git push -u origin main*)', 'Bash(git push --force*)', 'Bash(git push -f*)',
  'Bash(git reset --hard*)', 'Bash(git clean*)', 'Bash(git rebase*)', 'Bash(git branch -D*)', 'Bash(git worktree*)',
  'PowerShell(git push origin main*)', 'PowerShell(git push --force*)', 'PowerShell(git reset --hard*)',
  'PowerShell(git clean*)', 'PowerShell(git rebase*)', 'PowerShell(git worktree*)'
) -join ','

if (-not (Test-Path $costos)) { 'fecha;id;cuenta;modelo;esfuerzo;tope_usd;costo_usd;minutos;tipo;resultado' | Out-File $costos -Encoding UTF8 }

# ---------------------------------------------------------------- el worktree de cada trabajo
$traidos = @{}
function Worktree($t) {
  $repo = Join-Path $mc $t.repo
  if (-not (Test-Path (Join-Path $repo '.git'))) { throw "No encuentro el repo $repo" }
  $dir = Join-Path (Join-Path $base $Lote) $t.id
  if (Test-Path (Join-Path $dir '.git')) { return $dir }
  if (-not $traidos.ContainsKey($t.repo)) {
    & git -C $repo fetch origin --quiet
    if ($LASTEXITCODE -ne 0) { throw "git fetch falló en $($t.repo). ¿Hay internet?" }
    $traidos[$t.repo] = $true
  }
  New-Item -ItemType Directory -Force (Split-Path $dir -Parent) | Out-Null
  $existe = (& git -C $repo branch --list $t.rama | Out-String).Trim()
  if ($existe) { & git -C $repo worktree add --quiet $dir $t.rama 2>&1 | Out-Null }
  else {
    # «desde»: la rama de la que sale el worktree (por omisión origin/main); así una cadena sigue el trabajo de su paso
    # anterior sin esperar a que se fusione.
    $desde = 'origin/main'; if ($t.desde) { $desde = [string]$t.desde }
    & git -C $repo worktree add --quiet -b $t.rama $dir $desde 2>&1 | Out-Null
  }
  if (-not (Test-Path (Join-Path $dir '.git'))) { throw "No pude crear el worktree de $($t.id) en $dir" }
  return $dir
}

function Instrucciones($t, [string]$dir) {
  $f = Join-Path $aqui $t.instrucciones
  if (-not (Test-Path $f)) { throw "No encuentro las instrucciones $f" }
  $txt = Get-Content $f -Raw -Encoding UTF8
  $v = @{ ID = $t.id; RAMA = $t.rama; REPO = $t.repo; REPORTE = (Join-Path $reg "$($t.id).md"); HOY = (Get-Date -Format 'yyyy-MM-dd HH:mm') }
  if ($t.vars) { foreach ($p in $t.vars.PSObject.Properties) { $v[$p.Name] = ([string]$p.Value).Replace('{{MC}}', $mc) } }
  $ramas = @(); $reps = @()
  foreach ($d in @($t.depende_de)) { if ($d -and $porId.ContainsKey($d)) { $ramas += ('`' + $porId[$d].rama + '`'); $reps += ('`' + (Join-Path $reg "$d.md") + '`') } }
  $v['DEPS_RAMAS'] = ($ramas -join ', '); $v['DEPS_REPORTES'] = ($reps -join ', ')
  foreach ($k in $v.Keys) { $txt = $txt.Replace('{{' + $k + '}}', $v[$k]) }
  $out = Join-Path $reg "$($t.id).instrucciones.md"
  $txt | Out-File $out -Encoding UTF8
  return $out
}

# Cada sesión corre en su propio proceso de PowerShell (Start-Job), en su worktree.
$bloque = {
  param($dir, $cfg, $claudeArgs, $salida, $llave)
  [Console]::OutputEncoding = [Text.Encoding]::UTF8
  $env:PYTHONUTF8 = '1'
  Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue
  if ($llave) { $env:ANTHROPIC_API_KEY = $llave }
  if ($cfg) { $env:CLAUDE_CONFIG_DIR = $cfg } else { Remove-Item Env:CLAUDE_CONFIG_DIR -ErrorAction SilentlyContinue }
  Set-Location $dir
  $a = @($claudeArgs)
  $s = (& claude @a 2>&1 | Out-String)
  $s | Out-File $salida -Encoding UTF8
}

function Arranca($t) {
  $e = $est[$t.id]
  try { $dir = Worktree $t; $inst = Instrucciones $t $dir } catch {
    $e.estado = 'fallo'; $e.resultado = [string]$_; Anota "$($t.id): no arrancó: $_"; Ojo "[$(Hora)] $($t.id) no arrancó: $_"; return
  }
  $rep = Join-Path $reg "$($t.id).md"
  $sigue = ($e.PSObject.Properties.Name -contains 'reanudar') -and $e.reanudar
  if ($sigue) {
    $prompt = "Sigue el trabajo $($t.id) del lote $Lote donde se quedo. Relee tus instrucciones en $inst y tu reporte en $rep. " +
      'La sesion anterior se corto y un paso pudo quedar a medias: revisa primero en que estado quedo la carpeta y sigue. ' +
      'Trabajas solo y nadie te va a contestar: no hagas preguntas.'
  } else {
    $prompt = "Eres el trabajo $($t.id) del lote $Lote. Lee completo y sigue al pie de la letra $inst. " +
      'Trabajas solo y nadie te va a contestar: no hagas preguntas.'
  }
  $modelo = 'opus'; if ($t.modelo) { $modelo = [string]$t.modelo }
  $prompt += ' Modelos: lo que crea o verifica contenido lo haces tu. Para lo mecanico (buscar, contar, revisar formato, ' +
    'comparar listas, leer reportes de compilacion) usa subagentes con model sonnet.'
  # Fable solo cuando el trabajo lo pide por nombre en «modelo» (Chris, 17-dic): a esa sesión no se le dice «Nunca Fable».
  if ($modelo -notmatch '(?i)fable') { $prompt += ' Nunca Fable.' }
  $tope = 15.0; if ($t.tope_usd) { $tope = [double]$t.tope_usd }
  $args2 = @('-p', $prompt, '--model', $modelo)
  $esf = 'high'; if ($t.esfuerzo) { $esf = [string]$t.esfuerzo }
  $args2 += @('--effort', $esf)
  # «permisos_extra»: herramientas de más que solo ese trabajo necesita (por ejemplo ssh y scp para instalar en Moodle
  # con las reglas de la migración). Las prohibidas siguen ganando.
  $permJob = $permitidas
  $extra = @(@($t.permisos_extra) | Where-Object { $_ })
  if ($extra.Count -gt 0) { $permJob = $permitidas + ',' + ($extra -join ',') }
  $args2 += @('--permission-mode', 'acceptEdits', '--allowedTools', $permJob, '--disallowedTools', $prohibidas,
    '--add-dir', $reg, '--max-budget-usd', $tope.ToString('0.00', $inv), '--output-format', 'json')
  foreach ($x in @($t.dirs_extra)) { if ($x) { $args2 += @('--add-dir', (Join-Path $mc $x)) } }
  if ($sigue -and $e.sesion -and ($e.cuenta -eq $firma)) { $args2 += @('--resume', [string]$e.sesion) }
  $salida = Join-Path $reg ("{0}-{1}.json" -f $t.id, (Get-Date -Format 'yyyyMMdd-HHmmss'))
  $job = Start-Job -Name $t.id -ScriptBlock $bloque -ArgumentList $dir, $cfg, $args2, $salida, $llave
  $e.estado = 'corriendo'; $e.inicio = (Get-Date -Format 's'); $e.cuenta = $firma; $e.intentos = [int]$e.intentos + 1
  $e | Add-Member -Force NoteProperty reanudar $false
  $script:corriendo[$t.id] = @{ job = $job; salida = $salida; t0 = (Get-Date); modelo = $modelo; tope = $tope }
  Anota "$($t.id): arrancó ($modelo, $($t.esfuerzo), tope $tope USD) en $dir"
  Write-Host ("[{0}] Arrancó {1}: {2}" -f (Hora), $t.id, $t.titulo) -ForegroundColor Cyan
}

function Termina([string]$id) {
  $c = $script:corriendo[$id]; $t = $porId[$id]; $e = $est[$id]
  Receive-Job $c.job -ErrorAction SilentlyContinue | Out-Null
  Remove-Job $c.job -Force -ErrorAction SilentlyContinue
  $script:corriendo.Remove($id)
  $min = [math]::Round(((Get-Date) - $c.t0).TotalMinutes, 1)
  $txt = ''; if (Test-Path $c.salida) { $txt = Get-Content $c.salida -Raw -Encoding UTF8 }
  $j = $null
  try { $j = $txt | ConvertFrom-Json } catch {
    $l = ($txt -split "`r?`n" | Where-Object { $_.TrimStart().StartsWith('{') } | Select-Object -Last 1)
    try { $j = $l | ConvertFrom-Json } catch { }
  }
  $costo = 0.0; $tipo = 'sin-json'; $fallo = $false; $res = ''
  if ($j) { $costo = [double]$j.total_cost_usd; $tipo = [string]$j.subtype; $fallo = [bool]$j.is_error; $res = [string]$j.result; if ($j.session_id) { $e.sesion = [string]$j.session_id } }
  $limite = ($fallo -and ($res -match '(?i)limit|credit balance')) -or ((-not $j) -and ($txt -match '(?i)usage limit|hit your limit|limit reached'))
  $r = PrimerRenglon (Join-Path $reg "$id.md")
  $e.fin = (Get-Date -Format 's'); $e.minutos = [double]$e.minutos + $min; $e.costo_usd = [double]$e.costo_usd + $costo; $e.resultado = $r
  if ($r -match '^RESULTADO: LISTO') {
    if ($t.atencion -eq 'SEMI_ATTENDED') { $e.estado = 'listo-por-revisar' } else { $e.estado = 'listo' }
  } elseif ($limite) { $e.estado = 'limite'; $script:parar = $true }
  elseif ($tipo -match 'budget') { $e.estado = 'detenido'; $e.resultado = "Llegó a su tope de $($c.tope) USD. $r" }
  elseif ($r -match '^RESULTADO: DETENIDO') { $e.estado = 'detenido' }
  else { $e.estado = 'fallo'; if (-not $r) { $e.resultado = 'No dejó reporte.' } }
  ('{0};{1};{2};{3};{4};{5};{6};{7};{8};{9}' -f (Get-Date -Format 's'), $id, $firma, $c.modelo, $t.esfuerzo,
    $c.tope.ToString('0.00', $inv), $costo.ToString('0.000', $inv), $min, $tipo, ($e.resultado -replace ';', ',')) | Out-File $costos -Append -Encoding UTF8
  Anota "$($id): $($e.estado) en $min min · $($e.resultado)"
  $col = 'Yellow'; if ($e.estado -match '^listo') { $col = 'Green' }
  Write-Host ("[{0}] {1}: {2} ({3} min) {4}" -f (Hora), $id, $e.estado, $min, ([string]$e.resultado).Replace('RESULTADO: ', '')) -ForegroundColor $col
}

# ---------------------------------------------------------------- que la PC no se duerma
try {
  Add-Type -Namespace MC -Name DespiertoTandas -ErrorAction Stop -MemberDefinition `
    '[System.Runtime.InteropServices.DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint f);'
  [void][MC.DespiertoTandas]::SetThreadExecutionState([uint32]2147483649)
} catch { Ojo 'No pude evitar que la PC se suspenda: déjala conectada y sin suspender mientras trabaja.' }

# ---------------------------------------------------------------- el ciclo: arrancar lo que se pueda, recoger lo que acabe
$script:corriendo = @{}
$script:parar = $false
# Ojo: PowerShell no distingue mayúsculas, así que esta bandera NO puede llamarse $topeTotal: borraría el
# parámetro -TopeTotal y el lanzador correría sin tope (pasó el 17-dic: EST-13 arrancó con 66 USD de un tope de 75).
$script:paroPorTope = $false
# -TopeTotal (Chris, 17-dic: «prefiero que termine la mitad de lecciones a que deje lecciones a la mitad»): antes de
# arrancar un trabajo, lo gastado en el lote más lo que podría costar (el más caro hasta ahora, o su «estimado_usd»,
# o 25 USD) por cada sesión que corre y la nueva, tiene que caber en el tope total.
function CabeEnElTope($t) {
  if ($TopeTotal -le 0) { return $true }
  $g = 0.0; $mayor = 0.0
  foreach ($x in $trabajos) { $c = [double]$est[$x.id].costo_usd; $g += $c; if ($c -gt $mayor) { $mayor = $c } }
  if ($Cuenta -eq 'api') { $g = GastoApi }
  $uno = $mayor; if ($uno -le 0) { $uno = 25.0; if ($t.estimado_usd) { $uno = [double]$t.estimado_usd } }
  $proy = $g + ($script:corriendo.Count + 1) * $uno
  if ($proy -le $TopeTotal) { return $true }
  $script:topeMsg = ("Se detuvo limpio: van {0:N2} USD y {1} costaría unos {2:N2} USD más (lo de la sesión más cara hasta ahora); no cabe en el tope total de {3:N2} USD. Ningún trabajo quedó a la mitad." -f $g, $t.id, $uno, $TopeTotal)
  Anota $script:topeMsg
  return $false
}
Anota "Lote ${Lote}: empieza con la cuenta $firma, hasta $Max a la vez$(if ($Continuar) { ' (-Continuar)' })"
Write-Host ''
Write-Host "Lote ${Lote}: hasta $Max sesiones a la vez. No cierres esta ventana. Para ver cómo va, en otra ventana:" -ForegroundColor Cyan
Write-Host "   powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote $Lote -Estado"
Guarda
while ($true) {
  foreach ($id in @($script:corriendo.Keys)) {
    if (@('Completed', 'Failed', 'Stopped') -contains [string]$script:corriendo[$id].job.State) { Termina $id; Guarda }
  }
  # Lo que depende de algo que no terminó LISTO queda bloqueado.
  foreach ($t in $trabajos) {
    $e = $est[$t.id]
    if ($e.estado -ne 'pendiente' -or (NoSeCorre $t)) { continue }
    foreach ($d in @($t.depende_de)) {
      if ($d -and ((EstadoDe $d) -match '^(detenido|fallo|limite|bloqueado)$')) { $e.estado = 'bloqueado'; $e.resultado = "Espera a $d, que no terminó LISTO."; Guarda; break }
    }
  }
  if (-not $script:parar -and -not $script:paroPorTope) {
    foreach ($t in $trabajos) {
      if ($script:corriendo.Count -ge $Max) { break }
      if ($est[$t.id].estado -ne 'pendiente' -or (NoSeCorre $t)) { continue }
      $listas = $true
      foreach ($d in @($t.depende_de)) { if ($d -and ((EstadoDe $d) -notmatch '^listo')) { $listas = $false } }
      if ($listas -and -not (CabeEnElTope $t)) { $script:paroPorTope = $true; break }
      if ($listas) { Arranca $t; Guarda }
    }
  }
  if ($script:corriendo.Count -eq 0) {
    # Sin nada corriendo: solo se queda esperando si algún trabajo espera a otro lote que todavía puede terminar.
    $espera = $false
    if (-not $script:parar) {
      foreach ($t in $trabajos) {
        if ($est[$t.id].estado -ne 'pendiente' -or (NoSeCorre $t)) { continue }
        $externas = @(@($t.depende_de) | Where-Object { $_ -match '/' -and ((EstadoDe $_) -match '^(pendiente|corriendo)$') })
        if ($externas.Count -gt 0) { $espera = $true }
      }
    }
    if (-not $espera) { break }
    if (-not $script:avisoEspera) { Write-Host ("[{0}] Esperando a que termine el otro lote del que depende este; no cierres la ventana." -f (Hora)) -ForegroundColor Cyan; $script:avisoEspera = $true }
    Start-Sleep -Seconds 60
    continue
  }
  Start-Sleep -Seconds 20
}

try { [void][MC.DespiertoTandas]::SetThreadExecutionState([uint32]2147483648) } catch { }
Guarda
Tabla
$gasto = 0.0; foreach ($e in $est.Values) { $gasto += [double]$e.costo_usd }
Write-Host ''
if ($Cuenta -eq 'api') { Write-Host ("Pagado con los créditos de API en este lote: {0:N2} USD (dinero de verdad). Equivalente de todo el lote: {1:N2} USD." -f (GastoApi), $gasto) }
else { Write-Host ("Equivalente de este lote: {0:N2} USD (la suscripción no lo cobra; sirve para comparar)." -f $gasto) }
$pend = @($trabajos | Where-Object { $est[$_.id].estado -match '^(pendiente|detenido|fallo|limite|bloqueado)$' -and -not (NoSeCorre $_) })
if ($script:paroPorTope) {
  Ojo $script:topeMsg
  Ojo "Para seguir con un tope mayor, en esta misma ventana:"
  Ojo "   powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote $Lote -Cuenta $Cuenta -Continuar -TopeTotal <USD>"
} elseif ($script:parar -and $Cuenta -eq 'api') {
  Ojo "Se acabaron los créditos de API (o la organización llegó a su límite de gasto). Lo que iba a la mitad sigue después con:"
  Ojo "   powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote $Lote -Cuenta chris -Continuar"
} elseif ($script:parar) {
  $otra = 'chris'; if ($Cuenta -eq 'chris') { $otra = 'pato' }
  Ojo "La cuenta $Cuenta llegó a su límite. Sigue donde se quedó con la otra, en esta misma ventana:"
  Ojo "   powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote $Lote -Cuenta $otra -Continuar"
} elseif ($pend.Count -gt 0) {
  Ojo "Quedaron $($pend.Count) sin terminar (arriba). Avísale a Claude en el hilo; para reintentarlos:"
  Ojo "   powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote $Lote -Cuenta $Cuenta -Continuar"
} else {
  Bien "Lote $Lote terminado. Avísale a Claude en el hilo: lee los reportes y fusiona las ramas."
}
