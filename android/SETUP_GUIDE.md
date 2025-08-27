# GLMark2 Android Setup Guide for Windows

## 🚨 Prerequisites Installation

Before building the project, you need to install the following tools:

### 1. **Java Development Kit (JDK) - REQUIRED**

**Option A: Install OpenJDK 17 (Recommended)**
1. Download OpenJDK 17 from: https://adoptium.net/
2. Run the installer and follow the setup wizard
3. Set JAVA_HOME environment variable:
   ```powershell
   # Open PowerShell as Administrator and run:
   [Environment]::SetEnvironmentVariable("JAVA_HOME", "C:\Program Files\Eclipse Adoptium\jdk-17.0.x-hotspot", "Machine")
   [Environment]::SetEnvironmentVariable("PATH", $env:PATH + ";%JAVA_HOME%\bin", "Machine")
   ```

**Option B: Install Oracle JDK 17**
1. Download from: https://www.oracle.com/java/technologies/downloads/
2. Install and set JAVA_HOME as above

**Verify Java Installation:**
```powershell
java -version
javac -version
echo $env:JAVA_HOME
```

### 2. **Android Studio (Recommended)**

1. Download Android Studio from: https://developer.android.com/studio
2. Install and run the setup wizard
3. Install the following components:
   - Android SDK Platform 34 (Android 14)
   - Android SDK Build-Tools 35.x
   - Android NDK r27 (or r23c as fallback)
   - Android Emulator (optional)

### 3. **Android SDK Command Line Tools (Alternative)**

If you prefer command line only:
1. Download from: https://developer.android.com/studio#command-tools
2. Extract to a folder (e.g., `C:\Android\Sdk`)
3. Set environment variables:
   ```powershell
   [Environment]::SetEnvironmentVariable("ANDROID_HOME", "C:\Android\Sdk", "Machine")
   [Environment]::SetEnvironmentVariable("PATH", $env:PATH + ";%ANDROID_HOME%\tools;%ANDROID_HOME%\platform-tools", "Machine")
   ```

## 🔧 Project Setup

### Step 1: Verify Prerequisites
```powershell
# Check Java
java -version

# Check Android SDK (if using command line tools)
sdkmanager --list

# Check Gradle
.\gradlew.bat --version
```

### Step 2: Build the Project

**Option A: Using Android Studio**
1. Open Android Studio
2. Select "Open an existing Android Studio project"
3. Navigate to the `android` folder and select it
4. Wait for project sync
5. Click "Run" or "Build" → "Make Project"

**Option B: Using Command Line**
```powershell
# Navigate to android directory
cd android

# Clean and build
.\gradlew.bat clean
.\gradlew.bat assembleDebug

# Install on connected device
.\gradlew.bat installDebug
```

## 🐛 Troubleshooting

### Common Issues:

1. **"JAVA_HOME is not set"**
   - Install Java JDK 17
   - Set JAVA_HOME environment variable
   - Restart terminal/PowerShell

2. **"Android SDK not found"**
   - Install Android Studio or SDK command line tools
   - Set ANDROID_HOME environment variable
   - Install required SDK components

3. **"NDK not found"**
   - Install Android NDK r27 through Android Studio SDK Manager
   - Or download manually from: https://developer.android.com/ndk/downloads

4. **"Gradle sync failed"**
   - Check internet connection (Gradle needs to download dependencies)
   - Try: `.\gradlew.bat --refresh-dependencies`
   - Clear Gradle cache: `.\gradlew.bat clean`

5. **"Build failed with NDK errors"**
   - Try using NDK r23c instead of r27
   - Update `ndkVersion` in `app/build.gradle`

### Environment Variables Summary:
```powershell
# Required environment variables
JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.x-hotspot
ANDROID_HOME=C:\Users\YourUsername\AppData\Local\Android\Sdk
PATH=%PATH%;%JAVA_HOME%\bin;%ANDROID_HOME%\tools;%ANDROID_HOME%\platform-tools
```

## 📱 Testing the Build

1. **Connect Android Device:**
   - Enable Developer Options
   - Enable USB Debugging
   - Connect via USB

2. **Install and Run:**
   ```powershell
   .\gradlew.bat installDebug
   ```

3. **Check APK Location:**
   ```powershell
   dir app\build\outputs\apk\debug\
   ```

## ✅ Success Indicators

- ✅ Java version shows JDK 17
- ✅ Gradle build completes without errors
- ✅ APK is generated in `app\build\outputs\apk\debug\`
- ✅ App installs and runs on Android device

## 🆘 Getting Help

If you encounter issues:
1. Check the error messages carefully
2. Verify all prerequisites are installed
3. Try the troubleshooting steps above
4. Check the project's `BUILD_INSTRUCTIONS.md` for more details

The project is configured for Android 14 and should work with modern Android development tools!
