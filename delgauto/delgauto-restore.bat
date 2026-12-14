@echo off
title Delgauto setup - undo
cd /d "%~dp0"
echo  Putting the tablet's settings and removed apps back...
adb start-server >nul 2>&1
echo  Looking for the Galaxy Tab (it will not touch phones, Echo Dots or anything else)...
set SERIAL=
set MODEL=
for /f "skip=1 tokens=1,2" %%a in ('adb devices') do if "%%b"=="device" call :check %%a
if not defined SERIAL (
  echo.
  echo  No Galaxy Tab found. Plug the tablet in by USB, unlock it, allow USB debugging, and run this again.
  echo  ^(Devices adb can see right now:^)
  adb devices
  pause
exit /b
  exit /b
)
set ADB=adb -s %SERIAL%
echo  Using: %MODEL%  ^(%SERIAL%^)
echo.
%ADB% shell settings put global enable_freeform_support 0
%ADB% shell settings put global force_resizable_activities 0
%ADB% shell settings delete global hidden_api_policy
%ADB% shell settings put global stay_on_while_plugged_in 0
%ADB% shell settings put global window_animation_scale 1
%ADB% shell settings put global transition_animation_scale 1
%ADB% shell settings put global animator_duration_scale 1
%ADB% shell cmd package install-existing com.samsung.android.bixby.agent >nul 2>&1 && echo  restored com.samsung.android.bixby.agent
%ADB% shell cmd package install-existing com.samsung.android.bixby.wakeup >nul 2>&1 && echo  restored com.samsung.android.bixby.wakeup
%ADB% shell cmd package install-existing com.samsung.android.bixbyvision.framework >nul 2>&1 && echo  restored com.samsung.android.bixbyvision.framework
%ADB% shell cmd package install-existing com.samsung.android.visionintelligence >nul 2>&1 && echo  restored com.samsung.android.visionintelligence
%ADB% shell cmd package install-existing com.samsung.android.app.spage >nul 2>&1 && echo  restored com.samsung.android.app.spage
%ADB% shell cmd package install-existing com.samsung.android.game.gamehome >nul 2>&1 && echo  restored com.samsung.android.game.gamehome
%ADB% shell cmd package install-existing com.samsung.android.game.gametools >nul 2>&1 && echo  restored com.samsung.android.game.gametools
%ADB% shell cmd package install-existing com.samsung.android.game.gos >nul 2>&1 && echo  restored com.samsung.android.game.gos
%ADB% shell cmd package install-existing com.samsung.android.arzone >nul 2>&1 && echo  restored com.samsung.android.arzone
%ADB% shell cmd package install-existing com.samsung.android.aremoji >nul 2>&1 && echo  restored com.samsung.android.aremoji
%ADB% shell cmd package install-existing com.samsung.android.aremojieditor >nul 2>&1 && echo  restored com.samsung.android.aremojieditor
%ADB% shell cmd package install-existing com.samsung.android.ardrawing >nul 2>&1 && echo  restored com.samsung.android.ardrawing
%ADB% shell cmd package install-existing com.samsung.android.app.tips >nul 2>&1 && echo  restored com.samsung.android.app.tips
%ADB% shell cmd package install-existing com.samsung.android.tvplus >nul 2>&1 && echo  restored com.samsung.android.tvplus
%ADB% shell cmd package install-existing com.samsung.android.voc >nul 2>&1 && echo  restored com.samsung.android.voc
%ADB% shell cmd package install-existing com.samsung.android.kidsinstaller >nul 2>&1 && echo  restored com.samsung.android.kidsinstaller
%ADB% shell cmd package install-existing com.samsung.android.app.watchmanagerstub >nul 2>&1 && echo  restored com.samsung.android.app.watchmanagerstub
%ADB% shell cmd package install-existing com.samsung.android.service.stickercenter >nul 2>&1 && echo  restored com.samsung.android.service.stickercenter
%ADB% shell cmd package install-existing com.samsung.android.stickercenter >nul 2>&1 && echo  restored com.samsung.android.stickercenter
%ADB% shell cmd package install-existing com.facebook.appmanager >nul 2>&1 && echo  restored com.facebook.appmanager
%ADB% shell cmd package install-existing com.facebook.services >nul 2>&1 && echo  restored com.facebook.services
%ADB% shell cmd package install-existing com.facebook.system >nul 2>&1 && echo  restored com.facebook.system
%ADB% shell cmd package install-existing com.facebook.katana >nul 2>&1 && echo  restored com.facebook.katana
%ADB% shell cmd package install-existing com.microsoft.skydrive >nul 2>&1 && echo  restored com.microsoft.skydrive
%ADB% shell cmd package install-existing com.netflix.partner.activation >nul 2>&1 && echo  restored com.netflix.partner.activation
%ADB% shell cmd package install-existing com.netflix.mediaclient >nul 2>&1 && echo  restored com.netflix.mediaclient

echo  Done. Restart the tablet.
pause
exit /b

:check
set M=
for /f "tokens=*" %%m in ('adb -s %1 shell getprop ro.product.model') do set M=%%m
echo %M%| findstr /b /i "SM-X" >nul && (set SERIAL=%1& set MODEL=%M%)
exit /b
