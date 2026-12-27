# Android AI Agent Quickstart Guide

Run your own autonomous AI agent 24/7 on an Android device using Termux, PRoot-Distro, and OpenClaw—completely zero cloud server costs.

## Prerequisites
- Android device (Root not strictly required, Termux installed from F-Droid)
- Stable internet connection

## 1. Setup Termux & Ubuntu
```bash
pkg update && pkg install proot-distro
proot-distro install ubuntu
proot-distro login ubuntu
```

## 2. Install Node.js & OpenClaw
Follow standard Node.js 22 LTS installation in your Ubuntu container, then set up OpenClaw.

## 3. Health Monitoring
Use our provided utility script:
```bash
bash tools/android-health-check.sh
```

---
*Created by rotateman*
