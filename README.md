# Activity 13 – Firebase Authentication App

This Flutter app demonstrates a complete authentication flow using Firebase Authentication.  
The app supports:

- User registration  
- User sign-in  
- Viewing the signed‑in user’s email  
- Updating the user’s password  
- Signing out  

## 🔧 Tech Stack
- Flutter
- Dart
- Firebase Authentication
- Firebase Core

## 🚀 Features
### 1. Register
Users can create an account using email + password.  
Validation includes:
- Email must contain "@"
- Password must be 6+ characters

### 2. Sign In
Users can log in with the account they created.  
Errors from Firebase are shown clearly.

### 3. Profile Screen
After signing in, the user sees:
- Their email
- A button to update password
- A button to sign out

### 4. Update Password
Users can change their password (must be 6+ characters).

### 5. Sign Out
Signs the user out and returns them to the sign‑in screen.

## 📱 How to Run
1. Install dependencies:
