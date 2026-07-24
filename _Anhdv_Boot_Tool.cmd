@echo off
title Anhdv Boot Tool - anhdvboot.com

:: BatchGotAdmin
:-------------------------------------
REM  --> Check for permissions
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"

REM --> If error flag set, we do not have admin.
if '%errorlevel%' NEQ '0' (
    echo Requesting administrative privileges...
    goto UACPrompt
) else (
    goto gotAdmin
)

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    set params = %*:"=""
    echo UAC.ShellExecute "cmd.exe", "/c %~s0 %params%", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    pushd "%CD%"
    CD /D "%~dp0"
:-----------------------

mode con lines=30 cols=115

:Select
cls
echo.
echo Please select (Xin moi chon):
echo.
if exist "%~dp0Tool_Boot\" echo   [1]: Fix Boot and Change Bootloader
if exist "%~dp0Apps\Windows.exe" echo   [2]: Run Apps WinPE on Window
if exist "%~dp0Apps\Export_Wifi.cmd" echo   [3]: Export Wifi Connected
echo   [E]: EXIT
echo.
set /P ChonDATA= You will choose (Ban se chon) [ ? ] = 
echo.
IF %ChonDATA%==1 if exist "%~dp0Tool_Boot\" goto :Fixboot
IF %ChonDATA%==2 if exist "%~dp0Apps\Windows.exe" goto :RunApp
IF %ChonDATA%==3 if exist "%~dp0Apps\Export_Wifi.cmd" goto :Wifi
IF /I "%ChonDATA%"=="e" exit

goto :Select

:Fixboot
cls
echo.& echo Please select (Xin moi chon):& echo.
echo.& echo   [0]: Default Bootloader& echo   [1]: Bootloader Boot 2018& echo   [2]: Grub 2.06 Bootloader& echo   [3]: Grub 2.04 Bootloader& echo   [4]: Win 11 Bootloader& echo   [5]: Win 10 Bootloader& echo   [6]: Win 81 Bootloader& echo   [7]: Win7 Bootloader& echo   [8]: rEFInd Bootloader& echo   [9]: Clover Bootloader& echo   [m]: Memtest UEFI& echo   [p]: Memtest+ UEFI& echo   [E]: EXIT& echo.
set /P ChonDATA= You will choose (Ban se chon) [ ? ] = 
echo.
IF %ChonDATA%==0 goto :Default
IF %ChonDATA%==1 goto :Win8
IF %ChonDATA%==2 goto :Grub206
IF %ChonDATA%==3 goto :Grub204
IF %ChonDATA%==4 goto :Win11
IF %ChonDATA%==5 goto :Win10
IF %ChonDATA%==6 goto :Win81
IF %ChonDATA%==7 goto :Win7
IF %ChonDATA%==8 goto :refind
IF %ChonDATA%==9 goto :clover
IF %ChonDATA%==m goto :memtest
IF %ChonDATA%==p goto :memtestp
IF /I "%ChonDATA%"=="e" exit

goto :Select

:RunApp
@start "" /D"%~dp0Apps" "Windows.exe"
exit


:Wifi
call "%~dp0Apps\Export_Wifi.cmd"
goto :Select

:Default
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Default.7z -aoa -y
goto :end

:Win11
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Win11.7z -aoa -y
goto :end

:Win10
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Win10.7z -aoa -y
goto :end

:Win81
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Win81.7z -aoa -y
goto :end

:Win8
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_2018.7z -aoa -y
goto :end

:Win7
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Win7.7z -aoa -y
goto :end

:Grub206
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_Grub2-206.7z -aoa -y
goto :end

:Grub204
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_Grub2-204.7z -aoa -y
goto :end

:refind
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Clover.7z -aoa -y
goto :end

:clover
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Clover.7z -aoa -y
goto :end

:memtest
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Memtest86.7z -aoa -y
goto :end

:memtestp
cls
%~dp0Tool_Boot\7z.exe x -o"%~dp0" %~dp0Tool_Boot\_EFI_Memtest86+.7z -aoa -y
goto :end

:end
cls
echo.
echo Successfully (Thanh Cong).
echo Bam phim bat ky de thoat (Press any key to exit).
echo.
pause >nul
exit