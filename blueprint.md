# StoreEZ App Blueprint

## 1. Overview

StoreEZ is a secure, trust-first hybrid storage platform in India. It provides short-term luggage storage for travelers, monthly personal mini-warehouse storage for individuals, and inventory storage solutions for small B2B sellers. The application is designed to be safe, reliable, modern, and easy to use.

## 2. Style & Design (Theme)

- **Primary Color**: `#1F3C88` (Light Blue)
- **Background Color**: `#F0F8FF` (Very Light Blue)
- **Accent Color**: `#008080` (Teal)
- **Typography**: `Inter` (via google_fonts)
- **UI Design**: Card-based layout, soft shadows, rounded corners, line icons.
- **State Management**: `provider` for theme toggling and shared app state.
- **Routing**: `go_router` for declarative navigation.

## 3. Features & Implementation Plan

### Phase 1: Core Structure & Onboarding

- **[COMPLETED]** **Setup Dependencies**: Add `provider`, `google_fonts`, and `go_router` to `pubspec.yaml`.
- **[COMPLETED]** **Theming**: Implement a `theme.dart` file with `ThemeData` for both light and dark modes using the specified color scheme and `Inter` font.
- **[COMPLETED]** **Routing**: Configure `GoRouter` with initial routes for all screens.
- **[COMPLETED]** **Splash Screen**: Create a simple splash screen.
- **[COMPLETED]** **Onboarding Flow**: Implement a `PageView` with three informative onboarding screens.
- **[COMPLETED]** **Login/Signup Screen**: Design a minimal UI for phone number and OTP authentication.

### Phase 2: Main Application Screens

- **[COMPLETED]** **Home Dashboard**:
    - Build the main dashboard with a greeting and three primary service selection cards (Luggage, Personal, Business).
    - Add a section for displaying the active booking summary.
- **[COMPLETED]** **Main Navigation**: Implement a `BottomNavigationBar` for easy access to Home, Bookings, and Profile.
- **[COMPLETED]** **Profile & Support Screen**: Create the user profile screen with options for booking history, payments, and a CTA for the support chatbot.

### Phase 3: Booking & Storage Flow

- **[COMPLETED]** **Storage Selection (Luggage)**: Create the UI for selecting the number of bags and storage duration.
- **[COMPLETED]** **Storage Selection (Personal)**: Create the UI for selecting box size and handling optional photo uploads.
- **[COMPLETED]** **Storage Inquiry (Business)**: A simple screen with a Call to Action for B2B customers.
- **[COMPLETED]** **Nearby Locations Screen**:
    - Design the card-based list for displaying nearby storage locations.
    - Include a static, non-interactive map image as a header.
- **[COMPLETED]** **Booking Summary Screen**: A final review screen before payment.
- **[COMPLETED]** **Payment Screen**: A mock payment screen with options for UPI, card, and wallet.

### Phase 4: Post-Booking & Final Touches

- **[COMPLETED]** **Booking Status Screen**:
    - Design the visual stepper to track booking status (Booked, In Storage, Ready for Pickup).
    - Display a QR code for verification.
- **[COMPLETED]** **AI Chatbot**: Implement a floating action button to launch a mock chatbot interface.
- **[COMPLETED]** **Animations & Polish**: Add subtle screen transitions and micro-interactions.
- **[COMPLETED]** **Final Review**: Ensure all UI elements adhere to the style guide and the app is responsive.
