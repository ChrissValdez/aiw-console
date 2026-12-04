# Pasar las llaves de Coli (su voz de ElevenLabs y sus respuestas con IA) de la PC a la laptop (4-dic-2026, a pedido de Chris).
#
# Las llaves no van en git, por eso preparar-laptop.ps1 no las trae. Son estos archivos, en la carpeta herramientas
# del tablero: .llave-elevenlabs, .voz-elevenlabs, .modelo-elevenlabs, .velocidad-elevenlabs y .llave-openai.
#
#   En la PC:     powershell -ExecutionPolicy Bypass -File llaves-coli.ps1 exportar
#                 deja en el Escritorio el archivo llaves-coli.zip.
#   Pasa llaves-coli.zip a la laptop (memoria USB, OneDrive, Drive...). Es secreto: no lo compartas con nadie.
#   En la laptop: powershell -ExecutionPolicy Bypass -File llaves-coli.ps1 importar
#                 lo busca en el Escritorio o en Descargas y pone las llaves en los dos tableros:
#                 metodo-cantu-dashboard (A · Dashboard) y metodo-cantu-dashboard-main (B · Lecciones mate web (Coli)).
# Despues cierra las ventanas de los servidores y vuelve a abrir los accesos directos.
param([Parameter(Mandatory = $true)][ValidateSet("exportar", "importar")][string]$Que)

$ErrorActionPreference = "Stop"
$MC = Join-Path $env:USERPROFILE "Documents\AIW_Workspace\Metodo_Cantu"
$Tableros = @("metodo-cantu-dashboard", "metodo-cantu-dashboard-main") | ForEach-Object { Join-Path $MC "$_\herramientas" }
$Nombres = @(".llave-elevenlabs", ".voz-elevenlabs", ".modelo-elevenlabs", ".velocidad-elevenlabs", ".llave-openai")
$Escritorio = [Environment]::GetFolderPath("Desktop")
$Zip = Join-Path $Escritorio "llaves-coli.zip"

if ($Que -eq "exportar") {
    $tmp = Join-Path $env:TEMP "llaves-coli"
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    foreach ($n in $Nombres) {
        $hallado = $Tableros | ForEach-Object { Join-Path $_ $n } | Where-Object { Test-Path $_ } | Select-Object -First 1
        if ($hallado) { Copy-Item $hallado (Join-Path $tmp $n); Write-Host "Si: $n" } else { Write-Host "No esta: $n" -ForegroundColor Yellow }
    }
    if (-not (Get-ChildItem -Force $tmp)) { Write-Host "No encontre ninguna llave en $MC. Revisa que la PC tenga el tablero en esa carpeta." -ForegroundColor Red; exit 1 }
    Compress-Archive -Force -Path (Get-ChildItem -Force $tmp).FullName -DestinationPath $Zip
    Remove-Item -Recurse -Force $tmp
    Write-Host ""; Write-Host "Listo: $Zip. Pasalo a la laptop y ahi corre este mismo script con 'importar'." -ForegroundColor Green
    exit 0
}

$origen = @($Zip, (Join-Path $env:USERPROFILE "Downloads\llaves-coli.zip")) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $origen) { Write-Host "No encontre llaves-coli.zip ni en el Escritorio ni en Descargas." -ForegroundColor Red; exit 1 }
$tmp = Join-Path $env:TEMP "llaves-coli"
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
Expand-Archive -Force -Path $origen -DestinationPath $tmp
$puestos = 0
foreach ($t in $Tableros) {
    if (-not (Test-Path $t)) { Write-Host "No existe $t (corre antes preparar-laptop.ps1)." -ForegroundColor Yellow; continue }
    foreach ($f in Get-ChildItem -Force $tmp) { Copy-Item -Force $f.FullName (Join-Path $t $f.Name); $puestos += 1 }
    Write-Host "Llaves puestas en $t"
}
Remove-Item -Recurse -Force $tmp
if ($puestos -eq 0) { exit 1 }
Write-Host ""; Write-Host "Listo. Cierra las ventanas de los servidores de Coli y del tablero, y vuelve a abrir los accesos directos." -ForegroundColor Green
Write-Host "Ya puedes borrar llaves-coli.zip."
