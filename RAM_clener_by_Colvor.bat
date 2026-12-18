@echo off
cd /D "%~dp0"
rem chcp 866 >nul
:: 65001 - UTF-8
cls
title Очистка кэша ОЗУ

	rem Writen by Colvor
	rem Bassd on other, no my project EmptyStandbyList.exe
	rem You can find EmptyStandbyList.exe on https://wj32.org/wp/software/empty-standby-list/


rem В КОДЕ ПРОВЕРКИ АДМИНА НЕ ДОПУСКАЕТСЯ ИСПОЛЬЗОВАНИЯ КОММЕНАРИЕВ С ДВУМЯ ДВОЕТОЧИЯМИ ":", ИСПОЛЬЗОВАТЬ ТОЛЬКО "rem"

rem Проверка наличия прав Администратора (во избежания перезапуска bat если уже есть права Админа)
WHOAMI /PRIV | find /i "SeRemoteShutdownPrivilege" > nul
if %ERRORLEVEL% == 0 goto admin

powershell -Command "Start-Process 'cmd.exe' -ArgumentList '/c \"\"%~f0\" admin\"' -Verb RunAs"
exit

:admin



:check
if not exist "%appdata%\RAM_cleaner_by_Colvor" mkdir "%appdata%\RAM_cleaner_by_Colvor"
cd /D "%appdata%\RAM_cleaner_by_Colvor"
dir /B |find "EmptyStandbyList.exe"||(
echo Ошибка, нужжная програма не найдена, пробуем скачать.
echo Проверка наличия инетернета
ping google.com|find /I "TTL="||echo Ошибка, нет подключения к интернету && timeout /t 5 && exit



echo Скачиваем нужную программу
powershell Invoke-WebRequest -URI "'https://web.archive.org/web/20220626170945if_/https://wj32.org/wp/download/1455/'" -outfile "'%appdata%\RAM_cleaner_by_Colvor\EmptyStandbyList.exe'"
timeout /t 5
)



:st_m
cls
rem Читай тут: https://pc-consultant.ru/rabota-na-komp-yutere/kak-ochistit-operativnuyu-pamyat-komp-yutera-vindovs-7/
EmptyStandbyList
echo Закрой скрипт если требуется очистить только кеш озу, а не то что сейчас реально используется
timeout /t 5
EmptyStandbyList.exe workingsets
EmptyStandbyList.exe standbylist
timeout /t 60
EmptyStandbyList
echo Команда очистки выполнена - %time%
	exit



timeout /t 10 /nobreak
goto st_m