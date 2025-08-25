# Script PowerShell para build e execução automatizada
param(
    [switch]$Clean,
    [switch]$NoBuild,
    [switch]$Logs
)

Write-Host "🚀 ServiceControl Docker Management Script" -ForegroundColor Green

if ($Clean) {
    Write-Host "🧹 Limpando containers e volumes existentes..." -ForegroundColor Yellow
    docker-compose down -v
    docker system prune -f
}

if (-not $NoBuild) {
    Write-Host "🔨 Fazendo build da aplicação..." -ForegroundColor Yellow
    docker-compose build --no-cache
}

Write-Host "🚀 Iniciando serviços..." -ForegroundColor Yellow
docker-compose up -d

Write-Host "⏳ Aguardando serviços ficarem prontos..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

Write-Host "🔍 Verificando status dos serviços..." -ForegroundColor Yellow
docker-compose ps

Write-Host "🩺 Testando health check..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/api/health" -Method Get -TimeoutSec 10
    Write-Host "✅ API respondendo: $($response | ConvertTo-Json)" -ForegroundColor Green
} catch {
    Write-Host "❌ API não está respondendo ainda. Verificar logs." -ForegroundColor Red
}

if ($Logs) {
    Write-Host "📋 Exibindo logs..." -ForegroundColor Yellow
    docker-compose logs -f
}

Write-Host "🎯 Serviços disponíveis:" -ForegroundColor Cyan
Write-Host "   API: http://localhost:5000" -ForegroundColor White
Write-Host "   Swagger: http://localhost:5000" -ForegroundColor White
Write-Host "   Health: http://localhost:5000/api/health" -ForegroundColor White
Write-Host "   Mock Service B: http://localhost:3001" -ForegroundColor White