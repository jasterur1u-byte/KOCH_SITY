@echo off
chcp 65001 >nul
title Сборка КОЧ-СИТИ 3.2
echo =====================================
echo   Сборка КОЧ-СИТИ 3.2 для Windows
echo =====================================
where node >nul 2>nul
if errorlevel 1 (
  echo Не найден Node.js. Установи LTS-версию с https://nodejs.org/
  pause
  exit /b 1
)
echo Устанавливаем зависимости...
call npm install
if errorlevel 1 (echo Ошибка установки зависимостей.& pause & exit /b 1)
echo Собираем Windows EXE...
call npm run dist
if errorlevel 1 (echo Ошибка сборки.& pause & exit /b 1)
echo.
echo Готово! Установщик находится в папке dist.
pause
