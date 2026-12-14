@echo off
title Delgauto tablet setup
cd /d "%~dp0"
echo.
echo  ===== Delgauto tablet setup =====
echo  Put this file in your platform-tools folder (where adb.exe is).
echo  Plug the tablet in by USB, unlock it, and allow USB debugging if it asks.
echo.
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
)
set ADB=adb -s %SERIAL%
echo  Using: %MODEL%  ^(%SERIAL%^)
echo.
echo [1/6] Installing the newest Delgauto...
curl -sL -o delgauto.apk https://github.com/kingsofleonxmail-debug/my-tv-home-downloads/releases/latest/download/delgauto.apk
%ADB% install -r delgauto.apk
echo.

echo [2/6] Giving Delgauto its permissions...
%ADB% shell pm grant com.delgado.delgauto android.permission.ACCESS_FINE_LOCATION
%ADB% shell pm grant com.delgado.delgauto android.permission.ACCESS_COARSE_LOCATION
%ADB% shell pm grant com.delgado.delgauto android.permission.WRITE_SECURE_SETTINGS
%ADB% shell appops set com.delgado.delgauto SYSTEM_ALERT_WINDOW allow
%ADB% shell appops set com.delgado.delgauto REQUEST_INSTALL_PACKAGES allow
%ADB% shell cmd notification allow_listener com.delgado.delgauto/com.delgado.delgauto.MusicAccess
echo.

echo [3/6] Keeping Delgauto running while you drive...
%ADB% shell dumpsys deviceidle whitelist +com.delgado.delgauto
%ADB% shell cmd appops set com.delgado.delgauto RUN_ANY_IN_BACKGROUND allow
%ADB% shell cmd appops set com.delgado.delgauto RUN_IN_BACKGROUND allow
echo.

echo [4/6] Unlocking exact window placement (for Maps / Music on top)...
%ADB% shell settings put global enable_freeform_support 1
%ADB% shell settings put global force_resizable_activities 1
%ADB% shell settings put global hidden_api_policy 1
echo.

echo [5/6] Truck settings: screen stays on while charging, snappier animations...
%ADB% shell settings put global stay_on_while_plugged_in 7
%ADB% shell settings put global window_animation_scale 0.5
%ADB% shell settings put global transition_animation_scale 0.5
%ADB% shell settings put global animator_duration_scale 0.5
echo.

echo [6/6] Remove Samsung extras you won't use in the truck?
echo  (Bixby, Samsung Free, Game Launcher, AR Zone, Tips, TV Plus, Samsung Members,
echo   Facebook/Microsoft/Netflix preinstalls. Undo anytime with delgauto-restore.bat)
choice /c YN /m " Remove them"
if errorlevel 2 goto done
%ADB% shell pm uninstall --user 0 com.samsung.android.bixby.agent >nul 2>&1 && echo  removed com.samsung.android.bixby.agent
%ADB% shell pm uninstall --user 0 com.samsung.android.bixby.wakeup >nul 2>&1 && echo  removed com.samsung.android.bixby.wakeup
%ADB% shell pm uninstall --user 0 com.samsung.android.bixbyvision.framework >nul 2>&1 && echo  removed com.samsung.android.bixbyvision.framework
%ADB% shell pm uninstall --user 0 com.samsung.android.visionintelligence >nul 2>&1 && echo  removed com.samsung.android.visionintelligence
%ADB% shell pm uninstall --user 0 com.samsung.android.app.spage >nul 2>&1 && echo  removed com.samsung.android.app.spage
%ADB% shell pm uninstall --user 0 com.samsung.android.game.gamehome >nul 2>&1 && echo  removed com.samsung.android.game.gamehome
%ADB% shell pm uninstall --user 0 com.samsung.android.game.gametools >nul 2>&1 && echo  removed com.samsung.android.game.gametools
%ADB% shell pm uninstall --user 0 com.samsung.android.game.gos >nul 2>&1 && echo  removed com.samsung.android.game.gos
%ADB% shell pm uninstall --user 0 com.samsung.android.arzone >nul 2>&1 && echo  removed com.samsung.android.arzone
%ADB% shell pm uninstall --user 0 com.samsung.android.aremoji >nul 2>&1 && echo  removed com.samsung.android.aremoji
%ADB% shell pm uninstall --user 0 com.samsung.android.aremojieditor >nul 2>&1 && echo  removed com.samsung.android.aremojieditor
%ADB% shell pm uninstall --user 0 com.samsung.android.ardrawing >nul 2>&1 && echo  removed com.samsung.android.ardrawing
%ADB% shell pm uninstall --user 0 com.samsung.android.app.tips >nul 2>&1 && echo  removed com.samsung.android.app.tips
%ADB% shell pm uninstall --user 0 com.samsung.android.tvplus >nul 2>&1 && echo  removed com.samsung.android.tvplus
%ADB% shell pm uninstall --user 0 com.samsung.android.voc >nul 2>&1 && echo  removed com.samsung.android.voc
%ADB% shell pm uninstall --user 0 com.samsung.android.kidsinstaller >nul 2>&1 && echo  removed com.samsung.android.kidsinstaller
%ADB% shell pm uninstall --user 0 com.samsung.android.app.watchmanagerstub >nul 2>&1 && echo  removed com.samsung.android.app.watchmanagerstub
%ADB% shell pm uninstall --user 0 com.samsung.android.service.stickercenter >nul 2>&1 && echo  removed com.samsung.android.service.stickercenter
%ADB% shell pm uninstall --user 0 com.samsung.android.stickercenter >nul 2>&1 && echo  removed com.samsung.android.stickercenter
%ADB% shell pm uninstall --user 0 com.facebook.appmanager >nul 2>&1 && echo  removed com.facebook.appmanager
%ADB% shell pm uninstall --user 0 com.facebook.services >nul 2>&1 && echo  removed com.facebook.services
%ADB% shell pm uninstall --user 0 com.facebook.system >nul 2>&1 && echo  removed com.facebook.system
%ADB% shell pm uninstall --user 0 com.facebook.katana >nul 2>&1 && echo  removed com.facebook.katana
%ADB% shell pm uninstall --user 0 com.microsoft.skydrive >nul 2>&1 && echo  removed com.microsoft.skydrive
%ADB% shell pm uninstall --user 0 com.netflix.partner.activation >nul 2>&1 && echo  removed com.netflix.partner.activation
%ADB% shell pm uninstall --user 0 com.netflix.mediaclient >nul 2>&1 && echo  removed com.netflix.mediaclient

:done
echo.
echo  ===== All set =====
echo  Restart the tablet once so the window changes take effect.
echo.
pause
exit /b

:check
set M=
for /f "tokens=*" %%m in ('adb -s %1 shell getprop ro.product.model') do set M=%%m
echo %M%| findstr /b /i "SM-X" >nul && (set SERIAL=%1& set MODEL=%M%)
exit /b
