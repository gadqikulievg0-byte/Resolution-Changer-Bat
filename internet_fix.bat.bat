@echo off
chcp 65001 > nul
setlocal

:: Проверка прав администратора
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ОШИБКА] Запустите файл от имени администратора!
    pause
    exit /b 1
)

title Fix Internet (VPN Safe)

echo ========================================
echo    Сброс сетевых настроек (VPN Fix)
echo ========================================
echo.

echo [1/7] Очистка кэша DNS...
ipconfig /flushdns
echo.

echo [2/7] Обновление регистрации DNS...
ipconfig /registerdns
echo.

echo [3/7] Сброс IP (Release)...
timeout /t 2 /nobreak >nul
ipconfig /release
echo.

echo [4/7] Получение IP (Renew)...
ipconfig /renew
echo.

echo [5/7] Сброс протокола TCP/IP...
netsh int ip reset "%TEMP%\resetlog.txt"
echo.

echo [6/7] Сброс Winsock...
netsh winsock reset
echo.

echo [7/7] Сброс правил брандмауэра...
netsh advfirewall reset
echo.

echo ========================================
echo Все команды выполнены.
echo ВАЖНО: для применения Winsock и Firewall
echo ОБЯЗАТЕЛЬНА ПЕРЕЗАГРУЗКА.
echo ========================================
echo.
set /p ANSWER=Перезагрузить сейчас? (y/n):
if /i "%ANSWER%"=="y" (
    shutdown /r /t 5 /c "Перезагрузка для применения сетевых настроек"
)
pause