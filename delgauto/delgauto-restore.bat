@echo off
title Delgauto setup - undo
cd /d "%~dp0"
echo  Putting the tablet's settings and removed apps back...
adb wait-for-device
adb shell settings put global enable_freeform_support 0
adb shell settings put global force_resizable_activities 0
adb shell settings delete global hidden_api_policy
adb shell settings put global stay_on_while_plugged_in 0
adb shell settings put global window_animation_scale 1
adb shell settings put global transition_animation_scale 1
adb shell settings put global animator_duration_scale 1
adb shell cmd package install-existing com.samsung.android.bixby.agent >nul 2>&1 && echo  restored com.samsung.android.bixby.agent
adb shell cmd package install-existing com.samsung.android.bixby.wakeup >nul 2>&1 && echo  restored com.samsung.android.bixby.wakeup
adb shell cmd package install-existing com.samsung.android.bixbyvision.framework >nul 2>&1 && echo  restored com.samsung.android.bixbyvision.framework
adb shell cmd package install-existing com.samsung.android.visionintelligence >nul 2>&1 && echo  restored com.samsung.android.visionintelligence
adb shell cmd package install-existing com.samsung.android.app.spage >nul 2>&1 && echo  restored com.samsung.android.app.spage
adb shell cmd package install-existing com.samsung.android.game.gamehome >nul 2>&1 && echo  restored com.samsung.android.game.gamehome
adb shell cmd package install-existing com.samsung.android.game.gametools >nul 2>&1 && echo  restored com.samsung.android.game.gametools
adb shell cmd package install-existing com.samsung.android.game.gos >nul 2>&1 && echo  restored com.samsung.android.game.gos
adb shell cmd package install-existing com.samsung.android.arzone >nul 2>&1 && echo  restored com.samsung.android.arzone
adb shell cmd package install-existing com.samsung.android.aremoji >nul 2>&1 && echo  restored com.samsung.android.aremoji
adb shell cmd package install-existing com.samsung.android.aremojieditor >nul 2>&1 && echo  restored com.samsung.android.aremojieditor
adb shell cmd package install-existing com.samsung.android.ardrawing >nul 2>&1 && echo  restored com.samsung.android.ardrawing
adb shell cmd package install-existing com.samsung.android.app.tips >nul 2>&1 && echo  restored com.samsung.android.app.tips
adb shell cmd package install-existing com.samsung.android.tvplus >nul 2>&1 && echo  restored com.samsung.android.tvplus
adb shell cmd package install-existing com.samsung.android.voc >nul 2>&1 && echo  restored com.samsung.android.voc
adb shell cmd package install-existing com.samsung.android.kidsinstaller >nul 2>&1 && echo  restored com.samsung.android.kidsinstaller
adb shell cmd package install-existing com.samsung.android.app.watchmanagerstub >nul 2>&1 && echo  restored com.samsung.android.app.watchmanagerstub
adb shell cmd package install-existing com.samsung.android.service.stickercenter >nul 2>&1 && echo  restored com.samsung.android.service.stickercenter
adb shell cmd package install-existing com.samsung.android.stickercenter >nul 2>&1 && echo  restored com.samsung.android.stickercenter
adb shell cmd package install-existing com.facebook.appmanager >nul 2>&1 && echo  restored com.facebook.appmanager
adb shell cmd package install-existing com.facebook.services >nul 2>&1 && echo  restored com.facebook.services
adb shell cmd package install-existing com.facebook.system >nul 2>&1 && echo  restored com.facebook.system
adb shell cmd package install-existing com.facebook.katana >nul 2>&1 && echo  restored com.facebook.katana
adb shell cmd package install-existing com.microsoft.skydrive >nul 2>&1 && echo  restored com.microsoft.skydrive
adb shell cmd package install-existing com.netflix.partner.activation >nul 2>&1 && echo  restored com.netflix.partner.activation
adb shell cmd package install-existing com.netflix.mediaclient >nul 2>&1 && echo  restored com.netflix.mediaclient

echo  Done. Restart the tablet.
pause
