@echo off
echo Запуск локального сервера для NoxyDLC...
echo.

:: Определяем IP-адрес
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set ip=%%a
    goto :found
)

:found
set ip=%ip:~1%
echo.
echo ========================================
echo  Сервер запущен!
echo  Локальный доступ: http://localhost:8000
echo  Сетевой доступ:  http://%ip%:8000
echo ========================================
echo.
echo Отправьте эту ссылку друзьям: http://%ip%:8000
echo.

:: Запускаем сервер на всех интерфейсах
python -m http.server 8000 --bind 0.0.0.0

pause