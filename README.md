# Destiny Union - Matrimony App

**Destiny Union** is a comprehensive Matrimony Application built with Flutter. It provides a seamless platform for users to browse, search, and shortlist potential matches, featuring a modern UI with smooth animations and robust profile management capabilities.

## ✨ Features

- **Interactive Splash Screen**: Engaging startup experience with typewriter text effects, heart-fill animations, and dynamic water wave visual effects.
- **User Management (CRUD)**:
  - **Create**: Add new user profiles with detailed information.
  - **Read**: Browse a list of profiles with optimized rendering.
  - **Update**: Edit existing profile details easily.
  - **Delete**: Remove profiles with confirmation dialogs.
- **Advanced Search & Filters**:
  - Global search by Name, City, Email, or Mobile Number.
  - Age-based filtering (Min/Max range).
- **Smart Sorting**:
  - Sort profiles by Age (Ascending/Descending).
  - Sort by Name (A-Z / Z-A).
  - Sort by City.
- **Favorites**: Quickly shortlist profiles to the "Favorites" list for easy access.
- **Modern UI**:
  - Glassmorphism-inspired design elements.
  - Custom gradient themes (Red/Gold/Dark accents).
  - "About Us" section with developer and institution details.

## 🛠 Tech Stack

- **Frontend**: Flutter (Dart)
- **State Management**: `setState` (Native)
- **Networking**: `http` package
- **Backend**: MockAPI (Mock REST API integration)
- **Local Storage / Utilities**:
  - `sqflite` (Database readiness)
  - `path_provider`
  - `intl` (Date formatting)

## 🚀 Getting Started

This project is a starting point for a Flutter application.

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
- An IDE (VS Code or Android Studio) with Flutter extensions.

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/matrimony-flutter.git
   ```

2. **Navigate to the project directory:**
   ```bash
   cd matrimony
   ```

3. **Install dependencies:**
   ```bash
   flutter pub get
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

## 📱 Project Structure

```
lib/
├── database/        # Database helper classes
├── about.dart       # About Us page
├── add_edit.dart    # Form for Adding/Editing users
├── apiDemo.dart     # API service layer (MockAPI)
├── login_page.dart  # User authentication screen
├── main.dart        # Entry point
├── splash_screen.dart # Custom animated splash screen
├── user_list.dart   # Main dashboard with list, search, and sort
└── view_more.dart   # Detailed user profile view
```

## 👨‍💻 Credits

- **Developer**: Varun Pattani (23010101425)
- **Mentored by**: Prof. Mehul Bhundiya (School of Computer Science)
- **Institution**: Darshan University, Rajkot, Gujarat - INDIA

---

<center>
  <sub>Made with ❤️ in Flutter</sub>
</center>
