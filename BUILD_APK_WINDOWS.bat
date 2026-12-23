@echo off
setlocal
set GRADLE_VERSION=8.9
set GRADLE_DIR=%USERPROFILE%\.gradle\ipchanger\gradle-%GRADLE_VERSION%
set ZIP_PATH=%TEMP%\gradle-%GRADLE_VERSION%-bin.zip

if not exist "%GRADLE_DIR%\bin\gradle.bat" (
  echo Downloading Gradle %GRADLE_VERSION% from the official Gradle distribution site...
  if not exist "%USERPROFILE%\.gradle\ipchanger" mkdir "%USERPROFILE%\.gradle\ipchanger"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%ZIP_PATH%'"
  if errorlevel 1 goto failed
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Expand-Archive -LiteralPath '%ZIP_PATH%' -DestinationPath '%USERPROFILE%\.gradle\ipchanger' -Force"
  if errorlevel 1 goto failed
)

if not defined ANDROID_HOME set ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk
if not exist "%ANDROID_HOME%\platforms\android-35\android.jar" (
  echo Android SDK Platform 35 not found.
  echo Open Android Studio ^> SDK Manager and install Android SDK Platform 35, then run this file again.
  pause
  exit /b 1
)

call "%GRADLE_DIR%\bin\gradle.bat" assembleDebug
if errorlevel 1 goto failed

echo.
echo APK created at:
echo %CD%\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0

:failed
echo.
echo Build failed. Check the message above and make sure Android Studio and SDK Platform 35 are installed.
pause
exit /b 1
