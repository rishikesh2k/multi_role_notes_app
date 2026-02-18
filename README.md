
# 📝 Multi-Role Notes App with Offline Sync

A premium Flutter Notes Management App supporting multi-role login (Admin & User), offline persistence, sync simulation, and modern Clean Architecture with BLoC.

---

## 🚀 Features

### 🔐 Role-Based Login (Local)

* Login as **Admin** or **Regular User**
* Role persists across app restarts
* Local-only authentication (no backend)

---

### 🧑‍💼 Admin Dashboard

* View all notes
* Delete any note
* Sync all notes (simulated)
* Drawer-based navigation

---

### 👤 User Dashboard

* View only self-created notes
* Add, edit, delete personal notes

---

### 📝 Notes Module

Each note includes:

* Title
* Description
* Created Date
* User ID
* Sync Status
* Color Tag

Supports full **CRUD operations**.

---

### 🔄 Offline Sync Simulation

* "Sync Notes" button
* Simulated API call using `Future.delayed`
* Per-note sync indicator:

  * ✅ Green cloud → Synced
  * ❌ Red cloud → Unsynced
* Snackbar feedback (Success / Failed)

---

### 🌗 Dark / Light Mode

* Toggle theme from AppBar
* Theme preference saved locally
* Uses Material 3 design


---

### 🎨 Premium UI

* Material 3
* Consistent spacing (16px system)
* Rounded rectangular premium cards
* Smooth animations
* Empty state handling
* Color tagging for notes

---

## 🏗 Architecture

The project follows **Clean Architecture + BLoC pattern**.

```
lib/
 ├── core/
 │    ├── theme/
 │    └── injection_container.dart
 │
 ├── features/
 │    ├── auth/
 │    │    ├── domain/
 │    │    ├── data/
 │    │    └── presentation/
 │    │
 │    └── notes/
 │         ├── domain/
 │         ├── data/
 │         └── presentation/
 │
 └── main.dart
```

### Layers

* **Presentation** → UI + BLoC
* **Domain** → Entities + Usecases
* **Data** → Hive datasource + Repository implementation
* **Core** → Theme + Dependency Injection

---

## 🛠 Tech Stack

* **Flutter 3.x (Null Safety)**
* **BLoC (flutter_bloc)**
* **Hive (Offline persistence)**
* **Material 3 UI**

---

## 📦 Setup Instructions

### 1️⃣ Clone Repository

```bash
cd multi_role_notes_app
```

---

### 2️⃣ Install Dependencies

```bash
flutter pub get
```

---

### 3️⃣ Run Application

```bash
flutter run
```



---

## 🧠 Design Decisions

* Role-based UI separation for real-world simulation
* Hive used for local offline persistence
* Sync simulation implemented to demonstrate async handling
* Theme handled using Cubit for global state

