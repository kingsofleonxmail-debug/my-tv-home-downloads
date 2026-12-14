@echo off
title Delgauto tablet setup
cd /d "%~dp0"
echo.
echo  ===== Delgauto tablet setup =====
echo  Put this file in your platform-tools folder (where adb.exe is).
echo  Plug the tablet in by USB, unlock it, and allow USB debugging if it asks.
echo.
adb start-server >nul 2>&1
adb wait-for-device
for /f "tokens=*" %%m in ('adb shell getprop ro.product.model') do set MODEL=%%m
echo  Connected to: %MODEL%
echo.

echo [1/6] Installing the newest Delgauto...
curl -sL -o delgauto.apk https://github.com/kingsofleonxmail-debug/my-tv-home-downloads/releases/latest/download/delgauto.apk
adb install -r delgauto.apk
echo.

echo [2/6] Giving Delgauto its permissions...
adb shell pm grant com.delgado.delgauto android.permission.ACCESS_FINE_LOCATION
adb shell pm grant com.delgado.delgauto android.permission.ACCESS_COARSE_LOCATION
adb shell pm grant com.delgado.delgauto android.permission.WRITE_SECURE_SETTINGS
adb shell appops set com.delgado.delgauto SYSTEM_ALERT_WINDOW allow
adb shell appops set com.delgado.delgauto REQUEST_INSTALL_PACKAGES allow
adb shell cmd notification allow_listener com.delgado.delgauto/com.delgado.delgauto.MusicAccess
echo.

echo [3/6] Keeping Delgauto running while you drive...
adb shell dumpsys deviceidle whitelist +com.delgado.delgauto
adb shell cmd appops set com.delgado.delgauto RUN_ANY_IN_BACKGROUND allow
adb shell cmd appops set com.delgado.delgauto RUN_IN_BACKGROUND allow
echo.

echo [4/6] Unlocking exact window placement (for Maps / Music on top)...
adb shell settings put global enable_freeform_support 1
adb shell settings put global force_resizable_activities 1
adb shell settings put global hidden_api_policy 1
echo.

echo [5/6] Truck settings: screen stays on while charging, snappier animations...
adb shell settings put global stay_on_while_plugged_in 7
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
echo.

echo [6/6] Remove Samsung extras you won't use in the truck?
echo  (Bixby, Samsung Free, Game Launcher, AR Zone, Tips, TV Plus, Samsung Members,
echo   Facebook/Microsoft/Netflix preinstalls. Undo anytime with delgauto-restore.bat)
choice /c YN /m " Remove them"
if errorlevel 2 goto done
adb shell pm uninstall --user 0 com.samsung.android.bixby.agent >nul 2>&1 && echo  removed com.samsung.android.bixby.agent
adb shell pm uninstall --user 0 com.samsung.android.bixby.wakeup >nul 2>&1 && echo  removed com.samsung.android.bixby.wakeup
adb shell pm uninstall --user 0 com.samsung.android.bixbyvision.framework >nul 2>&1 && echo  removed com.samsung.android.bixbyvision.framework
adb shell pm uninstall --user 0 com.samsung.android.visionintelligence >nul 2>&1 && echo  removed com.samsung.android.visionintelligence
adb shell pm uninstall --user 0 com.samsung.android.app.spage >nul 2>&1 && echo  removed com.samsung.android.app.spage
adb shell pm uninstall --user 0 com.samsung.android.game.gamehome >nul 2>&1 && echo  removed com.samsung.android.game.gamehome
adb shell pm uninstall --user 0 com.samsung.android.game.gametools >nul 2>&1 && echo  removed com.samsung.android.game.gametools
adb shell pm uninstall --user 0 com.samsung.android.game.gos >nul 2>&1 && echo  removed com.samsung.android.game.gos
adb shell pm uninstall --user 0 com.samsung.android.arzone >nul 2>&1 && echo  removed com.samsung.android.arzone
adb shell pm uninstall --user 0 com.samsung.android.aremoji >nul 2>&1 && echo  removed com.samsung.android.aremoji
adb shell pm uninstall --user 0 com.samsung.android.aremojieditor >nul 2>&1 && echo  removed com.samsung.android.aremojieditor
adb shell pm uninstall --user 0 com.samsung.android.ardrawing >nul 2>&1 && echo  removed com.samsung.android.ardrawing
adb shell pm uninstall --user 0 com.samsung.android.app.tips >nul 2>&1 && echo  removed com.samsung.android.app.tips
adb shell pm uninstall --user 0 com.samsung.android.tvplus >nul 2>&1 && echo  removed com.samsung.android.tvplus
adb shell pm uninstall --user 0 com.samsung.android.voc >nul 2>&1 && echo  removed com.samsung.android.voc
adb shell pm uninstall --user 0 com.samsung.android.kidsinstaller >nul 2>&1 && echo  removed com.samsung.android.kidsinstaller
adb shell pm uninstall --user 0 com.samsung.android.app.watchmanagerstub >nul 2>&1 && echo  removed com.samsung.android.app.watchmanagerstub
adb shell pm uninstall --user 0 com.samsung.android.service.stickercenter >nul 2>&1 && echo  removed com.samsung.android.service.stickercenter
adb shell pm uninstall --user 0 com.samsung.android.stickercenter >nul 2>&1 && echo  removed com.samsung.android.stickercenter
adb shell pm uninstall --user 0 com.facebook.appmanager >nul 2>&1 && echo  removed com.facebook.appmanager
adb shell pm uninstall --user 0 com.facebook.services >nul 2>&1 && echo  removed com.facebook.services
adb shell pm uninstall --user 0 com.facebook.system >nul 2>&1 && echo  removed com.facebook.system
adb shell pm uninstall --user 0 com.facebook.katana >nul 2>&1 && echo  removed com.facebook.katana
adb shell pm uninstall --user 0 com.microsoft.skydrive >nul 2>&1 && echo  removed com.microsoft.skydrive
adb shell pm uninstall --user 0 com.netflix.partner.activation >nul 2>&1 && echo  removed com.netflix.partner.activation
adb shell pm uninstall --user 0 com.netflix.mediaclient >nul 2>&1 && echo  removed com.netflix.mediaclient

:done
echo.
echo  ===== All set =====
echo  Restart the tablet once so the window changes take effect.
echo.
pause
