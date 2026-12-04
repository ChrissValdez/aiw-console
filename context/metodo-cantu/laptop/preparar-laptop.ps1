# Preparar la laptop igual que la PC (3-dic-2026, a pedido de Chris).
#
# Se puede correr las veces que quieras: lo que ya esta hecho, lo salta.
#   1. Instala Git, Node.js y GitHub CLI con winget, si faltan.
#   2. Pide iniciar sesion en GitHub (se abre el navegador) y deja a git usando esa sesion.
#   3. Clona en Documents\AIW_Workspace los repos que falten (Landing y Studio no: estan archivados).
#   4. Crea el worktree metodo-cantu-dashboard-main (rama prototipo-local, sigue a origin/main), como en la PC.
#   5. Escribe los dos .cmd de la Linea B, que en la PC viven fuera de los repos.
#   6. Crea los accesos directos en el Escritorio, en la carpeta "Metodo Cantu - Launchers", empezando por el
#      "Prototipo unico" (tablero + Mate con Coli + Espanol con Coli + Mate slides, con su boton Sincronizar).
#   7. Deja lista la voz de Coli: pone la voz y el modelo que usa la PC y, si faltan, pide las dos llaves secretas
#      (ElevenLabs y OpenAI) con llaves-coli.ps1 escribir. Tambien se pueden pasar con llaves-coli.ps1 exportar/importar.
#
# Los launchers solo usan node y git (sin npm install): no hay dependencias que instalar.
# Las llaves de Coli (herramientas\.llave-*) no van en git: el paso 7 las pregunta (no se ven al pegarlas).

$ErrorActionPreference = "Stop"
$Owner = "ChrissValdez"
$Base = Join-Path $env:USERPROFILE "Documents\AIW_Workspace"
$MC = Join-Path $Base "Metodo_Cantu"

function Paso($t) { Write-Host ""; Write-Host "=== $t ===" -ForegroundColor Cyan }
function Recargar-Path {
    $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")
}
function Tiene($cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }

# --- 1. Programas ----------------------------------------------------------------------------------
Paso "1 de 7. Programas (Git, Node.js, GitHub CLI)"
if (-not (Tiene "winget")) {
    Write-Host "No encontre winget. Instala 'Instalador de aplicacion' desde la Microsoft Store y vuelve a correr esto." -ForegroundColor Red
    exit 1
}
$programas = @(
    @{ Cmd = "git";  Id = "Git.Git";           Nombre = "Git" },
    @{ Cmd = "node"; Id = "OpenJS.NodeJS.LTS"; Nombre = "Node.js" },
    @{ Cmd = "gh";   Id = "GitHub.cli";        Nombre = "GitHub CLI" }
)
foreach ($p in $programas) {
    if (Tiene $p.Cmd) { Write-Host "$($p.Nombre): ya esta."; continue }
    Write-Host "Instalando $($p.Nombre)... (si Windows pregunta, di que si)"
    winget install --id $p.Id -e --silent --accept-package-agreements --accept-source-agreements
    Recargar-Path
    if (-not (Tiene $p.Cmd)) {
        Write-Host "$($p.Nombre) se instalo pero esta ventana todavia no lo ve. Cierra PowerShell, abrelo de nuevo y vuelve a correr esto." -ForegroundColor Yellow
        exit 1
    }
}
git config --global core.longpaths true

# --- 2. GitHub -------------------------------------------------------------------------------------
Paso "2 de 7. Sesion de GitHub"
$ErrorActionPreference = "Continue"
gh auth status --hostname github.com *> $null
$conSesion = ($LASTEXITCODE -eq 0)
$ErrorActionPreference = "Stop"
if ($conSesion) {
    Write-Host "Ya hay sesion de GitHub."
} else {
    Write-Host "Se va a abrir el navegador. Copia el codigo de 8 letras que sale aqui, pegalo en la pagina y autoriza."
    Write-Host "Entra con la cuenta $Owner."
    gh auth login --hostname github.com --git-protocol https --web
    if ($LASTEXITCODE -ne 0) { Write-Host "No se pudo iniciar sesion. Vuelve a correr esto." -ForegroundColor Red; exit 1 }
}
gh auth setup-git --hostname github.com

# --- 3. Repos --------------------------------------------------------------------------------------
Paso "3 de 7. Repos"
New-Item -ItemType Directory -Force -Path $MC | Out-Null
$repos = @(
    @{ Nombre = "aiw-console";                      Donde = $Base },
    @{ Nombre = "metodo-cantu-dashboard";           Donde = $MC },
    @{ Nombre = "cantu-lessons";                    Donde = $MC },
    @{ Nombre = "cantu-revisiones";                 Donde = $MC },
    @{ Nombre = "cantu-espanol";                    Donde = $MC },
    @{ Nombre = "metodo-cantu-calculo";             Donde = $MC },
    @{ Nombre = "metodo-cantu-geometria-analitica"; Donde = $MC },
    @{ Nombre = "metodo-cantu-redes";               Donde = $MC },
    @{ Nombre = "metodo-cantu-tutor";               Donde = $MC },
    @{ Nombre = "cantu-quizzes-latex";              Donde = $MC }   # el mas pesado (~500 MB), va al final
)
$fallaron = @()
foreach ($r in $repos) {
    $dest = Join-Path $r.Donde $r.Nombre
    if (Test-Path -LiteralPath (Join-Path $dest ".git")) {
        # Ya estaba: lo trae al dia (solo avanza) para que lleguen el prototipo unico y llaves-coli.ps1.
        Write-Host "$($r.Nombre): ya estaba; traigo lo nuevo."
        git -C $dest -c gc.auto=0 pull --ff-only
        if ($LASTEXITCODE -ne 0) { Write-Host "  (no se pudo traer lo nuevo de $($r.Nombre); sigo con lo que hay)" -ForegroundColor Yellow }
        continue
    }
    Write-Host "Clonando $($r.Nombre)..."
    git clone "https://github.com/$Owner/$($r.Nombre).git" $dest
    if ($LASTEXITCODE -ne 0) { $fallaron += $r.Nombre }
}

# --- 4. Worktree del dashboard en main (lo usa B · Lecciones mate web (Coli)) ----------------------
Paso "4 de 7. metodo-cantu-dashboard-main"
$dash = Join-Path $MC "metodo-cantu-dashboard"
$dashMain = Join-Path $MC "metodo-cantu-dashboard-main"
if (Test-Path -LiteralPath (Join-Path $dashMain "prototipo")) {
    Write-Host "Ya estaba."
} elseif (Test-Path -LiteralPath (Join-Path $dash ".git")) {
    git -C $dash fetch origin main
    git -C $dash show-ref --verify --quiet refs/heads/prototipo-local
    if ($LASTEXITCODE -eq 0) {
        git -C $dash worktree add $dashMain prototipo-local
    } else {
        git -C $dash worktree add -b prototipo-local --track $dashMain origin/main
    }
    if ($LASTEXITCODE -ne 0) { $fallaron += "metodo-cantu-dashboard-main" }
} else {
    $fallaron += "metodo-cantu-dashboard-main"
}

# --- 5. Los .cmd de la Linea B (en la PC estan fuera de los repos) ----------------------------------
Paso "5 de 7. Los dos botones de Lecciones mate"
$slides = @'
@echo off
rem B - Lecciones mate slides: abre solo la galeria de slides (diseno del artefacto, http://127.0.0.1:8791/) con lo ultimo de GitHub.
rem Primero trae cantu-revisiones (asi el boton de adentro siempre es el mas nuevo, aunque el de antes tuviera un error)
rem y despues le pasa la mano a cantu-revisiones\abrir-galeria.cmd, que trae cantu-lessons y abre la galeria.
title Lecciones mate slides
cd /d "%~dp0cantu-revisiones"
git -c gc.auto=0 -c maintenance.auto=false pull --ff-only
if errorlevel 1 echo AVISO: no pude traer cantu-revisiones antes de abrir. Sigo con lo que hay.
call "%~dp0cantu-revisiones\abrir-galeria.cmd" %*
'@
$coli = @'
@echo off
rem B - Lecciones mate web (Coli): abre solo Mate con Coli (http://127.0.0.1:8806/) con lo ultimo de GitHub.
rem Primero trae cantu-revisiones (asi el boton de adentro siempre es el mas nuevo) y despues le pasa la mano a
rem cantu-revisiones\prototipos\galeria-coli\abrir-mate-con-coli.cmd, que trae cantu-lessons y el prototipo de Coli, arma y abre.
title Lecciones mate web (Coli)
cd /d "%~dp0cantu-revisiones"
git -c gc.auto=0 -c maintenance.auto=false pull --ff-only
if errorlevel 1 echo AVISO: no pude traer cantu-revisiones antes de abrir. Sigo con lo que hay.
call "%~dp0cantu-revisiones\prototipos\galeria-coli\abrir-mate-con-coli.cmd" %*
'@
$cmdSlides = Join-Path $MC "Lecciones mate slides.cmd"
$cmdColi = Join-Path $MC "Lecciones mate web (Coli).cmd"
[IO.File]::WriteAllText($cmdSlides, ($slides -replace "`r?`n", "`r`n") + "`r`n", [Text.Encoding]::ASCII)
[IO.File]::WriteAllText($cmdColi, ($coli -replace "`r?`n", "`r`n") + "`r`n", [Text.Encoding]::ASCII)
Write-Host "Listos."

# --- 6. Accesos directos -----------------------------------------------------------------------------
Paso "6 de 7. Accesos directos en el Escritorio"
$escritorio = [Environment]::GetFolderPath("Desktop")
$carpeta = Join-Path $escritorio "Metodo Cantu - Launchers"
New-Item -ItemType Directory -Force -Path $carpeta | Out-Null
$accesos = @(
    @{ Nombre = "Prototipo único (tablero + Coli)"; Destino = (Join-Path $MC "metodo-cantu-dashboard\abrir-prototipo.cmd") },
    @{ Nombre = "A · Dashboard (Moodle)";       Destino = (Join-Path $MC "metodo-cantu-dashboard\abrir-tablero.cmd") },
    @{ Nombre = "B · Lecciones mate slides";    Destino = $cmdSlides },
    @{ Nombre = "B · Lecciones mate web (Coli)"; Destino = $cmdColi },
    @{ Nombre = "C · Lecciones español";        Destino = (Join-Path $MC "cantu-espanol\abrir-espanol.cmd") }
)
$shell = New-Object -ComObject WScript.Shell
foreach ($a in $accesos) {
    if (-not (Test-Path -LiteralPath $a.Destino)) { Write-Host "Falta $($a.Destino): no creo '$($a.Nombre)'." -ForegroundColor Yellow; continue }
    $lnk = $shell.CreateShortcut((Join-Path $carpeta "$($a.Nombre).lnk"))
    $lnk.TargetPath = $a.Destino
    $lnk.WorkingDirectory = Split-Path -Parent $a.Destino
    $lnk.Save()
    Write-Host "Acceso: $($a.Nombre)"
}

# --- 7. Voz de Coli ----------------------------------------------------------------------------------
Paso "7 de 7. Voz de Coli"
# La voz, el modelo y la etiqueta no son secretos: son los mismos que usa la PC (4-dic-2026). Solo se ponen si faltan.
$fijos = @{ ".voz-elevenlabs" = "2dFMhTdnH47dvoQwHIvH"; ".modelo-elevenlabs" = "eleven_v4_turbo"; ".etiqueta-elevenlabs" = "[rapido]" }
$tableros = @(@("metodo-cantu-dashboard", "metodo-cantu-dashboard-main") | ForEach-Object { Join-Path $MC "$_\herramientas" } | Where-Object { Test-Path -LiteralPath $_ })
foreach ($t in $tableros) {
    foreach ($n in $fijos.Keys) {
        $archivo = Join-Path $t $n
        if (-not (Test-Path -LiteralPath $archivo)) { [IO.File]::WriteAllText($archivo, $fijos[$n], (New-Object Text.UTF8Encoding($false))) }
    }
}
$faltanLlaves = @($tableros | Where-Object { -not (Test-Path -LiteralPath (Join-Path $_ ".llave-elevenlabs")) -or -not (Test-Path -LiteralPath (Join-Path $_ ".llave-openai")) })
$llaves = Join-Path $Base "aiw-console\context\metodo-cantu\laptop\llaves-coli.ps1"
if ($tableros.Count -eq 0) {
    Write-Host "No encontre el tablero; la voz de Coli queda pendiente." -ForegroundColor Yellow
} elseif ($faltanLlaves.Count -eq 0) {
    Write-Host "Las llaves de Coli ya estaban."
} elseif (-not (Test-Path -LiteralPath $llaves)) {
    Write-Host "No encontre llaves-coli.ps1 en aiw-console; la voz de Coli queda pendiente." -ForegroundColor Yellow
} else {
    Write-Host "Ahora te pide las dos llaves de Coli: la de ElevenLabs (su voz) y la de OpenAI (sus respuestas)."
    Write-Host "Pega cada una y da Enter (no se ve mientras la pegas). En 'ID de la voz' y 'Modelo' solo da Enter."
    & $llaves escribir
}

Write-Host ""
if ($fallaron.Count -gt 0) {
    Write-Host "Termino, pero esto fallo: $($fallaron -join ', '). Vuelve a correr el script; lo que ya esta lo salta." -ForegroundColor Yellow
} else {
    Write-Host "Listo. Los accesos estan en el Escritorio, carpeta 'Metodo Cantu - Launchers'." -ForegroundColor Green
}
