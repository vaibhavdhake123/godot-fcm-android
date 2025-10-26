# 🔥 Godot Firebase Cloud Messaging (FCM) Plugin — Android

This is an **open-source Firebase Cloud Messaging (FCM) plugin** for **Godot 4.4.1+**, designed to help developers receive and handle push notifications directly in their Android games or apps — without needing any third-party dependency or native coding.

Developed and maintained by **Vaibhav Dhake** ❤️

---

## 🧩 Overview

The plugin integrates **Firebase Cloud Messaging (FCM)** into Godot Engine, allowing you to:

- ✅ Retrieve Firebase registration tokens  
- ✅ Receive push notifications from Firebase Console or your backend  
- ✅ Handle messages in GDScript  
- ✅ Use in both foreground & background  
- ✅ Fully compatible with Godot 4.4.1+  
- ✅ 100% Open Source under MIT License

---

## ⚙️ Step-by-Step Setup Guide

### 🪜 1. Add Plugin to Your Godot Project

Copy the entire folder from this repo into your Godot project directory:

---

### 🔥 2. Setup Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new Firebase project (or use an existing one)
3. Add a new **Android app** in Firebase
4. Enter your Godot game’s package name (for example: `com.example.mygame`)
5. Download the **google-services.json** file  
6. Copy it to your Godot project folder:

> ⚠️ Never upload your real `google-services.json` to public GitHub repositories.

---

### 🧠 3. Enable the Plugin in Godot

1. Open **Godot Engine**  
2. Go to **Project → Project Settings → Plugins**  
3. You’ll see **Godot FCM Plugin** in the list  
4. Enable it ✅

Once enabled, Godot will automatically register the Android plugin during build.

---

### 🧩 4. Add Example Script to Your Scene

You can use the included `example.gd` script to test notifications.

#### Steps:
1. Open your main scene or create a new one.
2. Add a **Node** (e.g., `Node` or `Node2D`).
3. Attach the script `addons/fcm/example.gd` to it.
4. Save and run your project on an Android device.

---

