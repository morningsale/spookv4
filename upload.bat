@echo off
setlocal

:: ============================================================
::  ElevateV4 GitHub Upload Script
::  Repo: soryedforgive/ElevateV4
:: ============================================================

set REPO=soryedforgive/ElevateV4
set BRANCH=main

echo [ElevateV4] Initializing git...

cd /d "%~dp0"

if not exist ".git" (
    git init
    git remote add origin https://github.com/%REPO%.git
) else (
    git remote set-url origin https://github.com/%REPO%.git
)

echo [ElevateV4] Staging all files...
git add -A

echo [ElevateV4] Committing...
git commit -m "chore: upload ElevateV4 respo build"

echo [ElevateV4] Pushing to %BRANCH%...
git branch -M %BRANCH%
git push -u origin %BRANCH% --force

if %ERRORLEVEL% NEQ 0 (
    echo [ElevateV4] Push failed. Make sure you are logged into GitHub.
    pause
    exit /b 1
)

echo [ElevateV4] Done! Files uploaded to github.com/%REPO%
pause
