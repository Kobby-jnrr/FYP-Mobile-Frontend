# Student Safety

Student Safety is a Flutter mobile application prototype designed to help students report digital abuse, access support resources, and follow safer online practices.

This project was built as a final year project concept around student protection, digital abuse awareness, and simple reporting workflows. The current version focuses on the mobile UI, navigation flow, state handling, and user experience. Most content is powered by mock data so the full experience can be demonstrated without a backend.

## Project Goals

The app is intended to:

- Give students a simple way to report cyberbullying, harassment, threats, and related digital abuse.
- Provide quick access to support, safety education, and emergency help.
- Show report progress in a way that feels understandable and reassuring.
- Demonstrate a clear, modern, student-friendly Flutter architecture for future extension.

## What Is Built Right Now

The current prototype already includes a solid front-end flow with multiple connected screens:

- Home dashboard with a hero section, quick actions, recent report previews, and shortcut navigation.
- Report Incident flow with abuse type selection, description input, anonymous reporting toggle, attachment placeholder, and multi-step state tracking.
- My Reports page with report filtering by status such as pending, in review, and resolved.
- Resources page with support information, articles, and links into safety education.
- Dedicated Safety Tips page for online protection guidance.
- Emergency Help modal with quick actions, support contact options, trusted contacts, and a shortcut into the report flow.
- Profile page with user info and quick menu shortcuts.
- Top-bar notifications sheet for mock updates and activity reminders.

## Current Prototype Scope

This repository is best described as a frontend-first prototype.

What is already working:

- Page navigation and tab navigation
- Widget structure and reusable UI components
- State management for report form progress and report filtering
- Mock data driven screens
- Basic widget tests for key user flows

What is still mocked or simplified:

- Authentication and user accounts
- Real database or backend API integration
- File upload and media attachment handling
- Persistent storage
- Live notifications
- Real counselor, helpline, or school-system integrations

## Main Features

### 1. Home

The home screen acts as the main dashboard of the app. It includes:

- A visual hero section with a strong safety-focused message
- Quick action cards for:
  - My Reports
  - Get Support
  - Safety Tips
  - Resources
- A recent reports preview section

### 2. Report Incident

The report screen is the heart of the app. It currently supports:

- Selecting an abuse type
- Writing a description of the incident
- Choosing to report anonymously
- A placeholder area for screenshots, images, or evidence
- Multi-step report progress state

This flow is managed with `flutter_bloc` and uses a `ReportFormCubit` to store and update form state.

### 3. My Reports

Students can view submitted reports in a structured list and filter them by status. This helps demonstrate how a student-facing report history could work in a real safety platform.

### 4. Resources

The resources section collects support-related information in one place, including:

- School policies
- Counseling service information
- Online safety guidance
- Helplines and text support
- Article-style safety content

### 5. Safety Tips

The Safety Tips screen was separated into its own dedicated page so it can be treated as a focused educational area rather than just another resource card.

It includes:

- Quick reminder messaging
- Key online safety tips
- What-to-do-next guidance
- A simple weekly safety checklist

### 6. Emergency Help

The emergency action is available from the center button in the bottom navigation and also through the home quick action.

This screen includes:

- Quick report shortcut
- Contact options
- Trusted contacts
- Counselor and helpline themed support actions

### 7. Profile

The profile screen provides a lightweight personal area where a student can view identity details and access shortcuts such as My Reports and other future account-related actions.

## Tech Stack

This project is built with:

- Flutter
- Dart
- `flutter_bloc` for state management
- `go_router` for navigation
- `equatable` for immutable state comparison
- `google_fonts` for typography
- `phosphor_flutter` for icons

## Architecture

The codebase follows a feature-first structure with shared design and utility layers.

### Top-Level Structure

```text
lib/
  app/
    app.dart
    app_router.dart
  core/
    constants/
    theme/
    widgets/
    extensions/
  features/
    emergency/
    home/
    my_reports/
    profile/
    report/
    resources/
    safety_tips/
    shell/
```

### Architecture Notes

- `app/` contains the application entry configuration and router setup.
- `core/` contains shared colors, spacing, theme, reusable widgets, and utility code.
- `features/` contains all user-facing modules grouped by responsibility.
- Several features follow a layered structure with:
  - `data/`
  - `domain/`
  - `presentation/`

This makes the app easier to extend later with repositories, APIs, and real services.

## Navigation Overview

The current app routes and flows include:

- `/` → main shell with bottom navigation
- `/my-reports` → detailed report history page
- `/safety-tips` → dedicated safety education page

Inside the app shell, the bottom navigation provides access to:

- Home
- Resources
- Report
- Profile

The Emergency flow is opened through a modal bottom sheet rather than a full route.

## Reusable Design System

The project includes a shared design system under `lib/core/` to keep the UI consistent.

This includes:

- central color constants
- spacing constants
- border radius and shadow constants
- shared text styles
- reusable widgets such as:
  - buttons
  - cards
  - chips
  - text fields
  - section headers
  - status badges
  - top and bottom navigation widgets

This makes the UI easier to maintain and helps keep screen designs visually consistent.

## State Management

The app currently uses `flutter_bloc` in the areas that need UI state:

- `ReportFormCubit` handles report input state
- `MyReportsCubit` handles report filtering state

For the rest of the screens, static or mock content is used where full state management is not yet necessary.

## Testing

The project currently includes widget tests for a few important interactions, including:

- App smoke rendering
- Notifications sheet opening
- Safety Tips navigation
- Emergency quick-report flow

Run tests with:

```bash
flutter test
```

## Getting Started

### Prerequisites

Make sure you have:

- Flutter installed
- A Flutter SDK version compatible with Dart `^3.11.1`
- An emulator, simulator, or physical device

### Installation

Clone the repository and install dependencies:

```bash
git clone <your-repository-url>
cd <repository-folder>
flutter pub get
```

### Run the App

```bash
flutter run
```

### Analyze the Code

```bash
flutter analyze
```

### Run Tests

```bash
flutter test
```

## Project Structure for Contributors

If you want to contribute or extend the app, these are the most important places to start:

- `lib/app/app_router.dart`
  - central route definitions
- `lib/core/theme/`
  - typography and theme setup
- `lib/core/widgets/`
  - reusable UI building blocks
- `lib/features/home/`
  - dashboard and quick actions
- `lib/features/report/`
  - report form flow
- `lib/features/my_reports/`
  - report history and filter logic
- `lib/features/resources/`
  - support resources
- `lib/features/safety_tips/`
  - dedicated safety education content
- `lib/features/emergency/`
  - emergency help modal and urgent actions

## Suggested Next Steps

If this project is continued beyond the current prototype stage, strong next improvements would be:

- Connect the report flow to a backend service
- Add login and role-based user support
- Save reports and profile data persistently
- Implement real file/image attachment uploads
- Add push notifications
- Add admin or staff moderation workflows
- Add analytics and audit logging for reports
- Improve accessibility and localization support

## Why This Project Matters

Student Safety is more than just a UI demo. It explores how technology can be used to create safer digital spaces for students by combining reporting, education, and support access in one mobile experience.

For teammates, friends, or future contributors, this repository should be easy to understand, easy to run, and easy to extend.
