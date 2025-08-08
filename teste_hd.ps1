# Teste de Velocidade de Disco - Standalone
# Usa arquivo ju.mp4 na mesma pasta para medir leitura/escrita sequencial

param(
    [string]$Arquivo = "ju.mp4",
    [switch]$Ajuda
)

if ($Ajuda) {
    Write-Host "Uso: .\teste_hd.ps1 [-Arquivo nome.mp4] [-Ajuda]"
    Write-Host "  -Arquivo: nome do arquivo para teste (padrao: ju.mp4)"
    Write-Host "  -Ajuda: mostra esta ajuda"
    exit 0
}

# Configurações
$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$srcPath = Join-Path $scriptDir $Arquivo

# Verifica se arquivo existe
if (-not (Test-Path $srcPath)) {
    Write-Host "[ERRO] Arquivo '$Arquivo' nao encontrado em: $scriptDir" -ForegroundColor Red
    exit 1
}

$fileSize = (Get-Item $srcPath).Length
$fileSizeMB = [math]::Round($fileSize / 1MB, 2)

Write-Host "Teste de Velocidade de Disco" -ForegroundColor Cyan
Write-Host "Arquivo: $Arquivo ($fileSizeMB MB)" -ForegroundColor Yellow
Write-Host "Pasta: $scriptDir" -ForegroundColor Yellow
Write-Host ""

# Teste de Leitura Sequencial
Write-Host "Testando Leitura Sequencial..." -ForegroundColor Green
try {
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $fs = [IO.File]::OpenRead($srcPath)
    $buffer = New-Object byte[] 8MB  # 8MB buffer
    
    $totalRead = 0
    while (($bytesRead = $fs.Read($buffer, 0, $buffer.Length)) -gt 0) {
        $totalRead += $bytesRead
    }
    
    $fs.Close()
    $sw.Stop()
    
    $readMBps = ($fileSize / 1MB) / $sw.Elapsed.TotalSeconds
    Write-Host "Leitura seq.: $([math]::Round($readMBps, 2)) MB/s" -ForegroundColor White
} catch {
    Write-Host "[ERRO] Falha na leitura: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Teste de Escrita Sequencial
Write-Host "Testando Escrita Sequencial..." -ForegroundColor Green
try {
    $tempFile = Join-Path $scriptDir "~write_test.tmp"
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $fs = [IO.File]::Open($tempFile, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None)
    $buffer = New-Object byte[] 8MB  # 8MB buffer
    
    $remaining = $fileSize
    while ($remaining -gt 0) {
        $chunk = [Math]::Min($buffer.Length, $remaining)
        $fs.Write($buffer, 0, $chunk)
        $remaining -= $chunk
    }
    
    $fs.Flush()
    $fs.Close()
    $sw.Stop()
    
    $writeMBps = ($fileSize / 1MB) / $sw.Elapsed.TotalSeconds
    Write-Host "Escrita seq.: $([math]::Round($writeMBps, 2)) MB/s" -ForegroundColor White
    
    # Remove arquivo temporário
    if (Test-Path $tempFile) {
        Remove-Item $tempFile -Force
    }
} catch {
    Write-Host "[ERRO] Falha na escrita: $($_.Exception.Message)" -ForegroundColor Red
    # Tenta remover arquivo temporário mesmo com erro
    if (Test-Path $tempFile) {
        Remove-Item $tempFile -Force -ErrorAction SilentlyContinue
    }
    exit 1
}

Write-Host ""
Write-Host "Teste concluido!" -ForegroundColor Green
