@echo off
title Ketchup Virus
color 0c

:: 1. Vraag bevestiging
set /p answer=Are you ready? (Y/N): 
if /I "%answer%"=="Y" (
    echo Ok, no prank today.
    pause
    exit
)

:: 2. Grote waarschuwing
mode con: cols=80 lines=25
cls
echo ================================================== 
echo.
echo        YOU'RE HACKED WITH THE KETCHUP VIRUS:)
echo.
echo ==================================================
timeout /t 3 >nul

:: 3. Countdown voor shutdown (3 seconden)
for /l %%i in (3,-1,1) do (
    cls
    echo ==================================================
    echo  SYSTEM SHUTDOWN INITIATED BY KETCHUP VIRUS
    echo.
    echo  Shutting down in %%i seconds...
    echo ==================================================
    timeout /t 1 >nul
)

:: 4. Verander achtergrond vóór shutdown
reg add "HKCU\Control Panel\Desktop" /v Wallpaper /t REG_SZ /d "C:\Users\laure\Downloads\e-sa-keaaa-1010-e-sa-keaaa-1010-image_1-180517_5062.jpg" /f
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters

:: 5. Zet nieuwe achtergrond voor na opstart
reg add "HKCU\Control Panel\Desktop" /v Wallpaper /t REG_SZ /d "C:\Users\laure\Downloads\you-got-pranked-632b2cb181.jpg" /f

:: 6. Start echte shutdown
shutdown /s /t 5 /c "You have been hacked by the Ketchup Virus!"
