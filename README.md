# Flutter Technical Assessment

This project is a **Flutter mobile application** created for a **technical examination**.  
It demonstrates API integration, state management, validation, testing, and clean project structure.

---

## Authentication API (Important)

This app uses the **ReqRes API** for authentication testing.

**ReqRes API Limitation**

ReqRes only allows **specific credentials** to return a successful response (`200 OK`).  
Any other credentials will return an error response (`400 Bad Request`).

### Valid Login Credentials

Use the following credentials to log in successfully:
Email: eve.holt@reqres.in
Password: cityslicka

### Login Screen Example

The image below shows the Login screen used in this application:

<p align="center">
  <img src="assets/images/login_page.png" width="300" />
</p>

---

## OTP Verification

After a successful login, the app navigates to an **OTP (One-Time Password) verification screen**.

**OTP API Limitation**

The **ReqRes API does not provide an OTP verification endpoint**.  
Because of this limitation, the OTP feature in this app is **simulated for demonstration purposes**.

### How OTP Works in This App

- The OTP screen accepts **any 6-digit numeric input**
- No real backend validation is performed
- The purpose of this screen is to demonstrate:
  - Input handling
  - Validation logic
  - Countdown timer behavior
  - State management using Provider

### OTP Screen Example

The image below shows the OTP verification screen:

<p align="center">
  <img src="assets/images/otp_page.png" width="300" />
</p>

## Why This Approach Was Used

Since this project is intended for a **technical assessment**, the OTP flow focuses on:

- Clean UI implementation
- Proper state handling
- Timer logic
- Readable and testable business logic

The structure allows a real OTP API to be integrated easily in the future.

---

## Sign Up (Account Creation)

This application includes a **Sign Up flow** to demonstrate account creation UI and validation.

**Sign Up API Limitation**

The **ReqRes API does not provide a real Sign Up / account creation API** that persists user data.  
Because of this, the Sign Up feature in this app is implemented **without a backend connection**.

### How Sign Up Works in This App

- Users can enter their email and required details
- Input validation is fully implemented
- The flow demonstrates:
  - Form validation
  - Error handling
  - Navigation between steps
  - State management using Provider

  **Important Note**

- No user data is saved to a backend
- No real account is created
- This screen exists to showcase **UI flow, validation logic, and clean architecture**

### Sign Up Screen Example

The image below shows the Sign Up screen used in this application:

<p align="center">
  <img src="assets/images/signup_page.png" width="250" />
  <img src="assets/images/profile_page.png" width="250" />
</p>

---

## Why This Approach Was Used

For the purpose of a **technical assessment**, this implementation focuses on:

- Frontend logic correctness
- Validation and UX
- Scalability for future backend integration

A real Sign Up API can be easily integrated later without changing the UI structure.

---
