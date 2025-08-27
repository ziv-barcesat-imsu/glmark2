# GLMark2 Android Build Instructions

This project has been updated to use modern Gradle build system for Android Studio compatibility.

## ⚠️ IMPORTANT: Prerequisites Required

**Before building, you MUST install Java JDK 17 and Android SDK.**
See [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed installation instructions.

## Prerequisites

- **Java JDK 17** (OpenJDK or Oracle JDK) - REQUIRED
- Android Studio (latest version recommended)
- Android SDK Platform 34 (Android 14)
- Android NDK r27 or later
- Android Build Tools 35.x or later

## Quick Start

1. **Install Prerequisites** (see [SETUP_GUIDE.md](SETUP_GUIDE.md))
2. **Open Android Studio**
3. **Select "Open an existing Android Studio project"**
4. **Navigate to the `android` folder and select it**
5. **Wait for the project to sync and download dependencies**
6. **Connect your Android device or start an emulator**
7. **Click "Run" or use Build > Make Project**

## Building from Command Line

```powershell
# Navigate to the android directory
cd android

# Build debug APK
.\gradlew.bat assembleDebug

# Build release APK
.\gradlew.bat assembleRelease

# Install on connected device
.\gradlew.bat installDebug
```

## Project Structure

The project has been restructured to follow modern Android conventions:

- `app/src/main/java/` - Java source files
- `app/src/main/jni/` - Native code and NDK configuration
- `app/src/main/res/` - Android resources
- `app/src/main/AndroidManifest.xml` - App manifest
- `app/build.gradle` - App-level build configuration

## Key Changes Made

1. **Updated to Gradle build system** - Replaced Ant with modern Gradle
2. **Android 14 compatibility** - Updated targetSdk to 34, minSdk to 23
3. **Modern permissions** - Updated storage permissions for Android 13+
4. **NDK r27** - Updated to use latest NDK with C++17 support
5. **Removed STLPort dependency** - Using modern C++ standard library

## Troubleshooting

If you encounter build issues:

1. **Java not found**: Install JDK 17 and set JAVA_HOME (see [SETUP_GUIDE.md](SETUP_GUIDE.md))
2. **NDK version issues**: Try using NDK r23c if r27 has compatibility problems
3. **Permission issues**: Ensure your device supports the required OpenGL ES 2.0
4. **Memory issues**: Increase Gradle memory in `gradle.properties` if needed

## Running the App

The app will install as "GLMark2" and can be launched from the app drawer. It provides OpenGL ES 2.0 benchmarking capabilities for Android devices.

## 📚 Additional Resources

- [SETUP_GUIDE.md](SETUP_GUIDE.md) - Detailed setup instructions
- [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) - Comprehensive build guide
