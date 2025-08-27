# Android NDK Installation Guide

## 🚨 NDK Required for Build

The build failed because Android NDK is not installed. Here's how to install it:

## Option 1: Using Android Studio (Recommended)

1. **Open Android Studio**
2. **Go to Tools → SDK Manager**
3. **Click on "SDK Tools" tab**
4. **Check "NDK (Side by side)"**
5. **Click "Apply" and wait for download/installation**

## Option 2: Using Command Line

If you have Android SDK command line tools:

```powershell
# Install NDK version 23.2.8568313 (recommended for this project)
sdkmanager "ndk;23.2.8568313"

# Or try other compatible versions:
sdkmanager "ndk;25.2.9519653"
sdkmanager "ndk;24.0.8215888"
```

## Option 3: Manual Download

1. **Download NDK from**: https://developer.android.com/ndk/downloads
2. **Extract to**: `%ANDROID_HOME%\ndk\23.2.8568313`
3. **Set environment variable**:
   ```powershell
   [Environment]::SetEnvironmentVariable("ANDROID_NDK_HOME", "%ANDROID_HOME%\ndk\23.2.8568313", "Machine")
   ```

## NDK Version Compatibility

This project works best with older NDK versions:

### **Recommended Versions (in order of preference):**
1. **`23.2.8568313`** - Most stable for legacy projects
2. **`24.0.8215888`** - Good balance of features and stability
3. **`25.2.9519653`** - Newer but still compatible
4. **`26.1.10909125`** - Latest but may have compatibility issues

### **Why Older NDK Versions?**
- Better compatibility with existing native code
- Fewer breaking changes in build system
- More stable for C++17 and legacy makefiles
- F-Droid successfully builds with NDK 23

## Verify Installation

After installation, try building again:

```powershell
cd android
.\gradlew.bat clean
.\gradlew.bat assembleDebug
```

## Troubleshooting NDK Issues

### If build still fails:

1. **Try different NDK version**:
   ```gradle
   // In app/build.gradle, change:
   ndkVersion "23.2.8568313"  // Try this first
   ndkVersion "24.0.8215888"  // Then this
   ndkVersion "25.2.9519653"  // Then this
   ```

2. **Check NDK installation**:
   ```powershell
   # List installed NDK versions
   dir "%ANDROID_HOME%\ndk\"
   ```

3. **Set NDK path explicitly**:
   ```powershell
   $env:ANDROID_NDK_HOME = "C:\Users\YourUsername\AppData\Local\Android\Sdk\ndk\23.2.8568313"
   ```

## Next Steps

Once NDK is installed, the project should build successfully!
