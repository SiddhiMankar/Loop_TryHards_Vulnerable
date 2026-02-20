# Vulnerable Demo App (Insecure)

This is a Flutter application intentionally built with multiple security vulnerabilities. It serves as a benchmark for mobile security scanners like **MobSF**.

## 🚩 Security Technical Debt (The Flaws)

This app demonstrates several critical security mistakes that frequently appear in real-world mobile applications.

### 1. Insecure Local Storage
- **Implementation**: Uses `shared_preferences`.
- **Vulnerability**: Data is stored in **Plaintext XML** at `/data/data/com.example.vuln_demo_app/shared_prefs/`.
- **Risk**: Any attacker with physical access or ADB access can extract sensitive tokens.

### 2. Hardcoded Secrets
- **Implementation**: API keys and secret tokens are stored as `const` strings in `lib/main.dart`.
- **Vulnerability**: Easily recoverable via static analysis and binary decompilation.
- **Risk**: Credentials can be stolen and used to compromise backend services.

### 3. Cleartext Networking (HTTP)
- **Implementation**: `cleartextTrafficPermitted="true"` is set in the Android Network Security Config.
- **Vulnerability**: Allows unencrypted HTTP communication.
- **Risk**: Vulnerable to Man-in-the-Middle (MITM) attacks on public Wi-Fi.

### 4. Over-Permissioning & Misconfiguration
- **Implementation**: `android:allowBackup="true"`.
- **Vulnerability**: Allows full app data extraction via `adb backup`.
- **Risk**: User data can be cloned to an external machine without rooting the device.

---

## 🔍 MobSF Analysis Goals
When uploading this app's APK to MobSF, look for these specific "Red" (High) findings:
- **Hardcoded Secret Finding**: Points to the dummy API key in the source code.
- **Cleartext Traffic Enabled**: Flagged in the Manifest analysis.
- **Insecure Shared Preferences**: Highlighted as a potential data leakage vector.