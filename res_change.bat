@echo off
set "FLAG=%TEMP%\res_toggle.flag"
set "QRES=C:\Tools\QRes.exe"

if exist "%FLAG%" (
    del "%FLAG%"
    "%QRES%" /x:2560 /y:1440 /r:320
) else (
    echo 1 > "%FLAG%"
    "%QRES%" /x:1600 /y:900 /r:320
)
