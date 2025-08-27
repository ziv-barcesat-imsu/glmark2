# GLMark2 Android Build Instructions for Android 14

## ✅ Project Setup Complete

The GLMark2 Android project has been successfully updated to use modern Gradle build system and is ready for Android Studio and Android 14.

## 📁 Project Structure

```
android/
├── app/
│   ├── src/main/
│   │   ├── java/org/linaro/glmark2/     # Java source files
│   │   ├── jni/                         # Native code & NDK config
│   │   ├── res/                         # Android resources
│   │   ├── assets/                      # App assets
│   │   └── AndroidManifest.xml         # Updated manifest
│   ├── build.gradle                     # App-level build config
│   └── proguard-rules.pro              # ProGuard rules
├── build.gradle                         # Project-level build config
├── settings.gradle                      # Project settings
├── gradle.properties                    # Gradle properties
├── gradlew.bat                         # Windows Gradle wrapper
├── gradle/wrapper/
│   ├── gradle-wrapper.jar              # Gradle wrapper JAR
│   └── gradle-wrapper.properties       # Wrapper properties
└── README.md                           # Build instructions
```

## 🔧 Key Updates Made

### 1. **Modern Build System**
- ✅ Replaced Ant with Gradle 8.2
- ✅ Updated to Android Gradle Plugin 8.2.2
- ✅ Modern project structure following Android conventions

### 2. **Android 14 Compatibility**
- ✅ `targetSdkVersion`: 34 (Android 14)
- ✅ `minSdkVersion`: 23 (Android 6.0)
- ✅ `compileSdkVersion`: 34
- ✅ Updated permissions for Android 13+ storage access

### 3. **NDK Configuration**
- ✅ Updated to NDK r27.2.11579218
- ✅ C++17 support enabled
- ✅ Removed deprecated STLPort dependency
- ✅ Updated paths for new project structure

### 4. **Modern Android Features**
- ✅ AndroidX support enabled
- ✅ Updated manifest with proper `exported` attributes
- ✅ Modern Material theme
- ✅ Proper permission handling

## 🚀 How to Build

### Option 1: Android Studio (Recommended)

1. **Open Android Studio**
2. **Select "Open an existing Android Studio project"**
3. **Navigate to the `android` folder and select it**
4. **Wait for project sync** (may take a few minutes on first run)
5. **Connect your Android device** or start an emulator
6. **Click "Run"** or use Build → Make Project

### Option 2: Command Line

```powershell
# Navigate to android directory
cd android

# Build debug APK
.\gradlew.bat assembleDebug

# Build release APK
.\gradlew.bat assembleRelease

# Install on connected device
.\gradlew.bat installDebug
```

## 📱 Device Requirements

- **Android 6.0 (API 23) or higher**
- **OpenGL ES 2.0 support required**
- **ARM64, ARMv7, x86, or x86_64 architecture**

## 🔍 Troubleshooting

### Common Issues:

1. **NDK Build Errors**
   - If NDK r27 has issues, try NDK r23c
   - Update `ndkVersion` in `app/build.gradle`

2. **Permission Issues**
   - Ensure device supports OpenGL ES 2.0
   - Grant storage permissions when prompted

3. **Memory Issues**
   - Increase Gradle memory in `gradle.properties`
   - Add `org.gradle.jvmargs=-Xmx4096m`

4. **Sync Issues**
   - Clean project: `.\gradlew.bat clean`
   - Invalidate caches in Android Studio

### Build Verification:

```powershell
# Test build
.\gradlew.bat assembleDebug

# Check APK location
dir app\build\outputs\apk\debug\
```

## 📋 Prerequisites Checklist

- [ ] Android Studio (latest version)
- [ ] Android SDK Platform 34
- [ ] Android NDK r27 (or r23c as fallback)
- [ ] Android Build Tools 35.x
- [ ] Java 8 or higher
- [ ] Android device with OpenGL ES 2.0 support

## 🎯 Next Steps

1. **Open in Android Studio** and let it sync
2. **Connect your Android device** (enable USB debugging)
3. **Build and run** the project
4. **Test the GLMark2 benchmarks** on your device

The project is now ready for modern Android development and should build successfully for Android 14 devices!
