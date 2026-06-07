@echo off
echo [INFO] Building Flutter Web project in release mode...
call flutter build web --release --base-href "/my_portfolio/"

if %ERRORLEVEL% neq 0 (
    echo [ERROR] Flutter build failed!
    exit /b %ERRORLEVEL%
)

echo [INFO] Checking git remote status...
git remote get-url origin >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo [WARNING] No remote 'origin' configured.
    echo Please configure a remote repository using:
    echo   git remote add origin https://github.com/your-username/my_portfolio.git
    echo And then push code using:
    echo   git push -u origin main
    echo After pushing, you can run this script again to deploy to gh-pages.
    exit /b 0
)

echo [INFO] Staging built files and pushing to 'gh-pages' branch...
git add -f build/web
git commit -m "Deploy: build web release"
git subtree push --prefix build/web origin gh-pages
git reset --hard HEAD~1

echo [INFO] Deployment completed successfully!
