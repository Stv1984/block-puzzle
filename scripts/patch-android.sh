#!/usr/bin/env bash
# Aplica orientación vertical e íconos sobre un proyecto android/ recién generado.
# Uso:  npx cap add android && bash scripts/patch-android.sh
set -e
M=android/app/src/main/AndroidManifest.xml
grep -q VIBRATE "$M" || sed -i 's|<uses-permission android:name="android.permission.INTERNET" />|<uses-permission android:name="android.permission.INTERNET" />\n    <uses-permission android:name="android.permission.VIBRATE" />|' "$M"
grep -q screenOrientation "$M" || sed -i 's|android:launchMode="singleTask"|android:launchMode="singleTask"\n            android:screenOrientation="portrait"|' "$M"
npx capacitor-assets generate --android --iconBackgroundColor '#43599f' --splashBackgroundColor '#33488f'
