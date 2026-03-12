# Script para subir el proyecto a GitHub
# USO: .\subir-github.ps1 "https://github.com/tu-usuario/mi-repo.git"
# O ejecuta sin parametros y te pedira la URL

param([string]$repoUrl)

if (-not $repoUrl) {
    $repoUrl = Read-Host "Pega la URL de tu repositorio (ej: https://github.com/usuario/App.git)"
}

Write-Host "Conectando con GitHub..." -ForegroundColor Cyan
git remote add origin $repoUrl 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote set-url origin $repoUrl
}
Write-Host "Subiendo codigo..." -ForegroundColor Cyan
git push -u origin main
Write-Host "Listo!" -ForegroundColor Green
