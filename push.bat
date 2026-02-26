@echo off
echo Setting up Git credentials...
echo.
echo NOTE: When prompted for password, use your GitHub token: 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
echo.
git push -u origin main
echo.
echo If this fails, run: git config --global credential.helper cache
echo Then try again with: git push origin main
pause
