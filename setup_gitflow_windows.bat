@echo off
setlocal

:: Configuración inicial
set REPO_NAME=GitFlowDemoAutomatizado
set AUTHOR_NAME=NombreDeEjemplo
set AUTHOR_EMAIL=usuario@example.com

:: Crear carpeta y repositorio
mkdir %REPO_NAME%
cd %REPO_NAME%
git init

:: Configurar usuario
git config user.name "%AUTHOR_NAME%"
git config user.email "%AUTHOR_EMAIL%"

:: Crear archivo inicial
echo Proyecto GitFlow > README.md
git add README.md
git commit -m "Inicio del proyecto"

:: Crear ramas base
git branch main
git checkout -b develop

:: Simular feature
git checkout -b feature/login
echo "Login feature" > login.txt
git add login.txt
git commit -m "Feature: login"
git checkout develop
git merge feature/login
git branch -d feature/login

:: Simular release
git checkout -b release/v1.0.0
echo "Preparando release 1.0.0" > release.txt
git add release.txt
git commit -m "Release: v1.0.0"
git checkout main
git merge release/v1.0.0
git tag -a v1.0.0 -m "Versión 1.0.0"
git checkout develop
git merge release/v1.0.0
git branch -d release/v1.0.0

:: Simular hotfix
git checkout -b hotfix/fix-login
echo "Fix login bug" > login.txt
git add login.txt
git commit -m "Hotfix: login bug"
git checkout main
git merge hotfix/fix-login
git tag -a v1.0.1 -m "Versión 1.0.1 - Hotfix"
git checkout develop
git merge hotfix/fix-login
git branch -d hotfix/fix-login

:: Mostrar estado final
echo.
echo ===== Repositorio listo =====
git log --oneline --graph --all
echo.
echo Tags creados:
git tag

endlocal
pause
