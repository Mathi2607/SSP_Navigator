# Flutter Project Setup Guide

## Emergency Navigator App

This document explains **all tools, installations, and processes** required to set up and run the *Emergency Navigator* Flutter project on a **Windows 10 system**, especially for **low-spec laptops (2 CPU cores)**.
It is intended for **new developers** who receive this source code and need a clear, step-by-step setup guide.

---

## 1. Project Overview

* **Project Name:** Emergency Navigator
* **Framework:** Flutter
* **Platform:** Android (Physical device only)
* **Development OS:** Windows 10
* **Target System:** Low-spec laptops (2-core CPU)

⚠️ This project is designed to run using a **real Android mobile phone**, not an emulator.

---

## 2. System Requirements

### Minimum Hardware

* CPU: 2 Core (Dual Core)
* RAM: 4 GB (8 GB recommended)
* Storage: 10–15 GB free space

### Software

* Windows 10 (64-bit)
* Internet connection (for initial setup)

---

## 3. Required Tools (Mandatory)

### 3.1 Flutter SDK

Flutter is the main framework used for this project.

**Installation Steps:**

1. Download Flutter SDK for Windows from: [https://flutter.dev/docs/get-started/install/windows](https://flutter.dev/docs/get-started/install/windows)
2. Extract the zip file (example location):

   ```
   C:\flutter
   ```
3. Add Flutter to **Environment Variables → Path**:

   ```
   C:\flutter\bin
   ```
4. Verify installation:

   ```bash
   flutter --version
   ```

---

### 3.2 Git

Git is required because Flutter internally uses Git.

**Installation Steps:**

1. Download Git for Windows: [https://git-scm.com/download/win](https://git-scm.com/download/win)
2. Install using default settings
3. Verify installation:

   ```bash
   git --version
   ```

---

### 3.3 Android Studio (SDK Only)

Android Studio is needed **only for Android SDK & platform tools**, not for heavy development.

⚠️ Emulator is NOT required and should NOT be installed.

**Installation Steps:**

1. Download Android Studio: [https://developer.android.com/studio](https://developer.android.com/studio)
2. During installation:

   * ✅ Install Android SDK
   * ❌ Do NOT install Android Emulator
   * ❌ Do NOT install HAXM

**Required SDK Components (SDK Manager):**

* Android SDK Platform (latest)
* Android SDK Platform Tools
* Android SDK Build Tools

---

### 3.4 Android USB Driver & ADB

Required to run the app directly on a physical mobile phone.

**Mobile Configuration:**

1. Enable **Developer Options** on the phone
2. Enable **USB Debugging**
3. Connect phone via USB cable

**Verify device connection:**

```bash
adb devices
```

If the device appears in the list, the setup is correct.

---

### 3.5 VS Code (Recommended IDE)

VS Code is lightweight and best suited for low-spec systems.

**Installation Steps:**

1. Download VS Code: [https://code.visualstudio.com/](https://code.visualstudio.com/)
2. Install required extensions:

   * Flutter
   * Dart

---

## 4. Environment Variable Setup

Set the following system environment variable:

```
ANDROID_HOME = C:\Users\<username>\AppData\Local\Android\Sdk
```

Add the following paths to **System Path**:

```
%ANDROID_HOME%\platform-tools
%ANDROID_HOME%\tools
%ANDROID_HOME%\tools\bin
```

Restart the system after configuration.

---

## 5. Project Setup Process

### Step 1: Clone or Copy Project

Copy the source code folder or clone it using Git.

### Step 2: Open Project

Open the project folder in **VS Code**.

### Step 3: Check Setup

Run the following command:

```bash
flutter doctor
```

✔ Fix all errors except Android Emulator (can be ignored).

### Step 4: Run the App

Ensure mobile is connected:

```bash
flutter devices
flutter run
```

---

## 6. Important Notes for Low-Spec Systems

❌ Do NOT use Android Emulator
❌ Do NOT run iOS Simulator
❌ Avoid running Android Studio and VS Code together
❌ Close unnecessary background applications

✅ Always use a **physical Android device**

---

## 7. Optional Tools (If Needed)

* Postman – API testing
* Chrome – Flutter web debugging (optional)
* Notepad++ – Quick file edits

---

## 8. Recommended Workflow

1. Connect Android phone
2. Open project in VS Code
3. Run `flutter run`
4. Debug and upgrade features

---

## 9. Common Issues & Solutions

### Device not detected

* Check USB Debugging
* Reconnect USB cable
* Run `adb devices`

### Flutter doctor errors

* Reinstall missing SDK tools
* Check environment variables

---

## 10. Conclusion

This document provides a **complete setup guide** for the Emergency Navigator Flutter project.
Following these steps ensures that any new developer can **install tools, configure the system, and run the project smoothly**, even on a low-end Windows laptop.
