# 📝 Taskati - Task Management App

**Taskati** is a professional task management mobile application built with **Flutter**. It helps users organize their daily activities, track tasks based on specific dates, and manage their profile with a clean, pixel-perfect UI.

---

## 🚀 Features

- **Local Storage:** Uses **Hive** for fast and reliable local data persistence.
- **Dynamic Theming:** Seamless switching between **Light** and **Dark** modes.
- **Task Management:** - Add tasks with titles, descriptions, dates, and times.
  - Categorize tasks by color.
  - Mark tasks as completed or delete them using **Dismissible** gestures.
- **Date Filtering:** A horizontal calendar to filter and view tasks for any specific day of the year.
- **Profile Customization:** Users can update their name and profile picture (Camera/Gallery) with real-time updates across the app.
- **Responsive Design:** Built using **Flutter ScreenUtil** to ensure a consistent experience across all screen sizes.

---

## 🛠️ Tech Stack

* **Framework:** [Flutter](https://flutter.dev/)
* **Language:** [Dart](https://dart.dev/)
* **Local Database:** [Hive](https://pub.dev/packages/hive)
* **State Management:** `setState` & `ValueListenableBuilder` (Reactive UI)
* **Key Packages:** * `flutter_screenutil` (Responsive UI)
    * `intl` (Date Formatting)
    * `image_picker` (Profile Image)
    * `lottie` (Animations)

---

## 📸 Screenshots

| Light Mode | Dark Mode | Add Task | Profile |
| :---: | :---: | :---: | :---: |
| <img src="https://github.com/user-attachments/assets/eabcaae7-136e-4be8-98d2-8b6e78fec15d" width="160"> | <img src="https://github.com/user-attachments/assets/75a25156-f42e-4f71-aa92-28229e58b4ea" width="160"> | <img src="https://github.com/user-attachments/assets/a4276da9-a1b7-4f85-90a5-104caaff2b13" width="160"> | <img src="https://github.com/user-attachments/assets/d1eda137-784e-4775-9ef9-ac4e00608baa" width="160"> |

---

## 🏗️ Project Structure

The project follows a clean and organized directory structure:
```text
lib/
├── Core/          # App colors, text styles, and assets constants
├── Pages/         # UI Screens (Home, Add Task, Profile, Splash, etc.)
├── widgets/       # Reusable custom UI components
└── main.dart      # App entry point & Theme configuration
