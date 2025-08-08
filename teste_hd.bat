@echo off
setlocal

echo Teste de Velocidade de Disco - Standalone
echo ========================================
echo.

rem Verifica se PowerShell está disponível
where powershell >nul 2>&1
if errorlevel 1 (
    echo [ERRO] PowerShell nao encontrado. Este script requer PowerShell.
    pause
    exit /b 1
)

rem Verifica se arquivo ju.mp4 existe
if not exist "%~dp0ju.mp4" (
    echo [ERRO] Arquivo "ju.mp4" nao encontrado na pasta: %~dp0
    echo.
    echo Para usar outro arquivo, execute:
    echo powershell -ExecutionPolicy Bypass -File "%~dp0teste_hd.ps1" -Arquivo "nome_do_arquivo"
    echo.
    pause
    exit /b 2
)

rem Executa o teste
echo Executando teste...
echo.
powershell -ExecutionPolicy Bypass -File "%~dp0teste_hd.ps1" %*

echo.
echo Pressione qualquer tecla para sair...
pause >nul
