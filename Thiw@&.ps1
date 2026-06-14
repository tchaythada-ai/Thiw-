function Banner {
    Clear-Host

    Write-Host ""
    Write-Host "████████╗██╗  ██╗██╗██╗    ██╗" -ForegroundColor Magenta
    Write-Host "╚══██╔══╝██║  ██║██║██║    ██║" -ForegroundColor Magenta
    Write-Host "   ██║   ███████║██║██║ █╗ ██║" -ForegroundColor Cyan
    Write-Host "   ██║   ██╔══██║██║██║███╗██║" -ForegroundColor Cyan
    Write-Host "   ██║   ██║  ██║██║╚███╔███╔╝" -ForegroundColor Blue
    Write-Host "   ╚═╝   ╚═╝  ╚═╝╚═╝ ╚══╝╚══╝ " -ForegroundColor Blue

    Write-Host ""
    Write-Host "              THIW" -ForegroundColor White
    Write-Host "========================================" -ForegroundColor DarkGray
    Write-Host ""
}

Banner

Write-Host "[1/8] Enabling Game Mode..." -ForegroundColor Yellow
reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 1 /f | Out-Null

Write-Host "[2/8] Enabling HAGS..." -ForegroundColor Yellow
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f | Out-Null

Write-Host "[3/8] Setting Power Plan..." -ForegroundColor Yellow
powercfg /setactive SCHEME_MIN | Out-Null

Write-Host "[4/8] Optimizing Network..." -ForegroundColor Yellow
netsh int tcp set global autotuninglevel=normal | Out-Null

Write-Host "[5/8] Disabling Mouse Acceleration..." -ForegroundColor Yellow
reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f | Out-Null
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f | Out-Null
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f | Out-Null

Write-Host "[6/8] Disabling Game DVR..." -ForegroundColor Yellow
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f | Out-Null
reg add "HKCU\System\GameConfigStore" /v GameDVR_FSEBehavior /t REG_DWORD /d 2 /f | Out-Null

Write-Host "[7/8] Configuring Dynamic Tick..." -ForegroundColor Yellow
bcdedit /set disabledynamictick yes

Write-Host "[8/8] Configuring Platform Tick..." -ForegroundColor Yellow
bcdedit /set useplatformtick yes

Write-Host ""
Write-Host "========================================" -ForegroundColor DarkGray
Write-Host "          THIW COMPLETED" -ForegroundColor Green
Write-Host "     Restarting in 10 seconds..." -ForegroundColor White
Write-Host "========================================" -ForegroundColor DarkGray

Start-Sleep -Seconds 10
Restart-Computer -Force