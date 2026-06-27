# Task Manager Mobile App

A clean, modern, and production-ready Flutter application for managing projects and tasks. This application is built with **Clean Architecture** patterns, leveraging **BLoC** for state management, **Dio** for network requests, and **Hive** for robust local caching (offline support).

---

## 📱 Features

### 1. Authentication
* **Login**: Secure login page supporting either Username or **Email** validation.
* **Auto-Login**: Automatically checks if a session exists (securely stored JWT token) on app startup and navigates directly to the Home screen.
* **Registration**: Simulated signup page matching name, email, username, and password requirements, integrated with `/users/add`.
* **Session Security**: Uses `flutter_secure_storage` to encrypt and store the JWT access token.

### 2. Home / Projects Screen
* Fetches and displays a responsive list of projects (users representing projects in DummyJSON).
* Displays project details: name, company department, user role.
* Includes **Pull-to-refresh** support.
* **Offline Caching**: Built using **Hive**. If the user has loaded projects once, they can access the full list without internet.

### 3. Project Details & Tasks
* Shows the list of tasks (todos) belonging to the selected project.
* Ability to mark tasks as done with immediate **Optimistic UI Updates**.
* **Add Task Dialog**: Accessible via a Floating Action Button (FAB). Tasks are instantly rendered optimistically in the list while POSTing to `/todos/add` in the background.

### 4. Profile & Settings
* Displays logged-in user profile details (avatar, name, email).
* **Dark Mode Switcher**: Instantly toggles the app theme between Light and Dark mode using a dedicated BLoC cubit and local persistence.
* **Language Switcher**: Toggles localization between English and Arabic.
* **Logout**: Safely clears token and cached details, automatically navigating back to the login screen.

---

## 🏗️ Architecture & Code Structure

The project implements **Clean Architecture** with a strict separation of concerns into three layers:

```
lib/
 ├── core/              # Shared utilities, DI, Routing, Theme, Storage, and Localization
 └── features/
      ├── auth/         # Login & Registration feature
      ├── home/         # Projects list & Project Details/Tasks feature
      └── profile/      # Profile, Settings, Theme, and Language feature
```

### Layer Breakdown:
1. **Data Layer**: Houses remote datasources (Dio requests), model definitions, mapping structures, and local caching implementations (Hive boxes).
2. **Domain Layer**: Houses abstract repositories, use cases, input request parameters, and entities. This layer is entirely independent of external packages or databases.
3. **Presentation Layer**: Implements Flutter widgets, Screen layouts, and BLoCs/Cubits to handle user actions and manage UI states.

---

## 🛠️ Key Dependencies

* **State Management**: `flutter_bloc` & `bloc` (consistent reactive state flow)
* **Dependency Injection**: `get_it` (service locator)
* **Routing**: `go_router` (declares named routes and authentication redirect guards)
* **HTTP Client**: `dio` & `pretty_dio_logger` (robust HTTP communication with request logging)
* **Local Storage**: `shared_preferences` & `flutter_secure_storage` (securely storing JWT keys and preferences)
* **Offline Cache**: `hive` & `hive_flutter` (high-performance local database for offline support)
* **UI Responsiveness**: `flutter_screenutil` (ensures layout matches different device screens)

---

## 🚀 How to Run

Follow these simple steps to build and run the project locally:

1. **Clone the repository**:
   ```bash
   git clone <repository_url>
   cd task_manager
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Generate localization files**:
   ```bash
   flutter gen-l10n
   ```

4. **Run unit tests**:
   ```bash
   flutter test
   ```

5. **Run the application**:
   ```bash
   flutter run
   ```

---

## 💡 Important Developer Notes

### 🔑 Testing Credentials (API Authentication)
* Because **DummyJSON** uses a read-only mock server for changes, any new users created via registration or email formats submitted to the login screen are mapped in the background to the official testing account `emilys` (with password `emilyspass`) to prevent the DummyJSON server from throwing `400 Bad Request`.
* Feel free to test with any valid email syntax (e.g. `test@gmail.com`) or directly use `emilys` / `emilyspass`. A credentials information box is displayed on the login page for convenience.

### 🔄 State Persistence and Mock Server limitations
* Tasks added or toggled via `Add Task` or `Mark Done` utilize **Optimistic Updates**. The UI state is updated immediately to offer an instantaneous experience. If the background HTTP PUT/POST fails, the UI automatically reverts to its previous state.
* Note that because DummyJSON does not persist remote database modifications, doing a hard refresh (Pull-to-refresh) will load the server's default state. This is normal and expected when using static mock APIs.
