@echo off
title SUBIR A GITHUB - ProyectoPortafolioFS2
cd /d "%~dp0"

where git >nul 2>nul || (
  echo [ERROR] Git no esta instalado. Descargalo de https://git-scm.com/download/win
  pause
  exit /b 1
)

set "REPO=https://github.com/Benjamin-Tapia/ProyectoPortafolioFS2.git"

if not exist .git (
  git init
)

rem Configura autor solo para este repositorio si no hay uno global
git config user.name >nul 2>nul || git config user.name "Benjamin-Tapia"
git config user.email >nul 2>nul || git config user.email "216804459+Benjamin-Tapia@users.noreply.github.com"

git add .
git commit -m "Portafolio full stack: React + Spring Boot + MySQL (Laragon) con JWT y roles" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" -m "Claude-Session: https://claude.ai/code/session_01Ht9bK4fDQtnwNp7FvPkx3y"
git branch -M main

git remote get-url origin >nul 2>nul && git remote set-url origin %REPO% || git remote add origin %REPO%

echo.
echo Subiendo a %REPO% ...
echo (Si aparece una ventana de inicio de sesion de GitHub, inicia sesion y autoriza)
git push -u origin main

echo.
git log --oneline -1
pause
