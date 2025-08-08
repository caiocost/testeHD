@echo off
setlocal

rem Parametro: letra do drive (ex: C)
if "%~1"=="" (
  set "drive=%CD:~0,1%"
) else (
  set "drive=%~1"
)
set "drive=%drive::=%"
set "drive=%drive:~0,1%"

where winsat >nul 2>&1
if errorlevel 1 goto :ERR_NOWINSAT

set "xmlw=%TEMP%\winsat_%drive%_write_%RANDOM%.xml"
set "xmlr=%TEMP%\winsat_%drive%_read_%RANDOM%.xml"

echo Testando usando arquivo ju.mp4 na mesma pasta

set "scriptdir=%~dp0"
set "src=%scriptdir%ju.mp4"
if not exist "%src%" goto :ERR_NOFILE

rem Leitura sequencial (MB/s) lendo o arquivo todo
powershell -NoProfile -Command "$p='%src%'; $len=(Get-Item $p).Length; $sw=[Diagnostics.Stopwatch]::StartNew(); $fs=[IO.File]::OpenRead($p); $buf=New-Object byte[] 8388608; while(($n=$fs.Read($buf,0,$buf.Length)) -gt 0){}; $fs.Close(); $sw.Stop(); $mbs=($len/1MB)/$sw.Elapsed.TotalSeconds; Write-Output ('Leitura seq.: {0:N2} MB/s' -f $mbs)"

rem Escrita sequencial (MB/s) escrevendo zeros do mesmo tamanho de ju.mp4
powershell -NoProfile -Command "$p='%src%'; $len=(Get-Item $p).Length; $dest=[IO.Path]::Combine([IO.Path]::GetDirectoryName($p),'~write_test.tmp'); $buf=New-Object byte[] 8388608; $sw=[Diagnostics.Stopwatch]::StartNew(); $fs=[IO.File]::Open($dest,[IO.FileMode]::Create,[IO.FileAccess]::Write,[IO.FileShare]::None); $remaining=$len; while($remaining -gt 0){ $chunk=[Math]::Min($buf.Length,$remaining); $fs.Write($buf,0,$chunk); $remaining-=$chunk }; $fs.Flush(); $fs.Close(); $sw.Stop(); $mbs=($len/1MB)/$sw.Elapsed.TotalSeconds; Write-Output ('Escrita seq.: {0:N2} MB/s' -f $mbs); Remove-Item $dest -Force -ErrorAction SilentlyContinue"

echo Concluido.
endlocal
goto :EOF

goto :EOF

:ERR_NOWINSAT
echo [ERRO] winsat.exe nao encontrado. Este script usa o WinSAT - presente no Windows 7/8/10/11.
exit /b 1

:ERR_NOFILE
echo [ERRO] Arquivo "ju.mp4" nao encontrado na mesma pasta do script: %~dp0
exit /b 2