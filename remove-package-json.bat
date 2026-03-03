@echo off
echo ========================================
echo   Removing package.json files...
echo ========================================
echo.

cd /d D:\openclaw-workspace\blue-light-glasses

if exist "package.json" (
    del package.json
    echo [OK] package.json deleted
) else (
    echo [INFO] package.json not found
)

if exist "package-lock.json" (
    del package-lock.json
    echo [OK] package-lock.json deleted
) else (
    echo [INFO] package-lock.json not found
)

if exist "node_modules" (
    rmdir /s /q node_modules
    echo [OK] node_modules deleted
) else (
    echo [INFO] node_modules not found
)

echo.
echo ========================================
echo   Complete! Now commit to GitHub:
echo   git add .
echo   git commit -m "Remove package files"
echo   git push
echo ========================================
echo.
pause
