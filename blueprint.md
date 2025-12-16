
# Blueprint: Aplikasi To Do List Flutter

Dokumen ini menguraikan arsitektur, fitur, dan rencana implementasi untuk aplikasi To Do List yang dibangun dengan Flutter dan Firebase.

## 1. Ikhtisar Proyek

Aplikasi ini adalah **To Do List** sederhana yang memungkinkan pengguna untuk mengelola tugas mereka. Pengguna dapat mendaftar, masuk, membuat, melihat, memperbarui, dan menghapus tugas. Aplikasi ini terintegrasi penuh dengan Firebase untuk autentikasi dan penyimpanan data realtime.

**Fitur Utama:**
- Autentikasi Pengguna (Email/Password & Google Sign-In).
- Manajemen Tugas (CRUD - Create, Read, Update, Delete).
- Sinkronisasi data realtime dengan Cloud Firestore.
- Filter tugas berdasarkan kategori dan status *completed*.
- Tampilan profil pengguna dengan statistik sederhana.
- Navigasi modern menggunakan Bottom Navigation Bar.
- Arsitektur bersih untuk skalabilitas dan pemeliharaan.

## 2. Arsitektur & Struktur Proyek

Aplikasi ini akan mengikuti prinsip **Clean Architecture** dengan memisahkan lapisan UI, logika bisnis, dan data.

```
lib/
├── main.dart                 # Entry point, inisialisasi Firebase & Provider
|
├── src/
│   ├── app.dart              # Konfigurasi MaterialApp, tema, dan router
│   │
│   ├── core/
│   │   ├── router/
│   │   │   └── app_router.dart # Konfigurasi GoRouter untuk navigasi
│   │   └── utils/
│   │       └── app_strings.dart # Konstanta string
│   │
│   ├── data/
│   │   ├── models/           # Model data (Task, User)
│   │   │   ├── task_model.dart
│   │   │   └── user_model.dart
│   │   └── services/         # Komunikasi dengan Firebase
│   │       ├── auth_service.dart
│   │       └── firestore_service.dart
│   │
│   ├── logic/
│   │   └── providers/        # State Management (ChangeNotifier)
│   │       ├── auth_provider.dart
│   │       └── task_provider.dart
│   │
│   └── ui/
│       ├── screens/          # Halaman utama aplikasi
│       │   ├── auth/
│       │   │   └── login_screen.dart
│       │   ├── main/
│       │   │   ├── main_scaffold.dart  # Scaffold utama dengan Bottom Nav Bar
│       │   │   ├── home_screen.dart
│       │   │   ├── add_edit_task_screen.dart
│       │   │   └── profile_screen.dart
│       │   └── splash_screen.dart  # Layar Pemuatan awal
│       │
│       └── widgets/          # Widget yang dapat digunakan kembali
│           ├── task_list_item.dart
│           └── loading_indicator.dart
│
└── firebase_options.dart     # Dihasilkan oleh FlutterFire
```

## 3. Rencana Implementasi

1.  **Setup & Dependensi**: Tambahkan `firebase_auth`, `cloud_firestore`, `google_sign_in`, `provider`, `go_router`, dan `intl` ke `pubspec.yaml`.
2.  **Model**: Buat kelas `Task` dan `AppUser` dengan metode `fromMap` dan `toMap`.
3.  **Layanan (Services)**:
    *   `AuthService`: Implementasikan logika untuk login, registrasi, logout (Email & Google).
    *   `FirestoreService`: Implementasikan logika CRUD untuk tugas di Firestore.
4.  **Provider (State Management)**:
    *   `AuthProvider`: Kelola state autentikasi pengguna.
    *   `TaskProvider`: Kelola state dan logika bisnis terkait tugas.
5.  **Navigasi (Routing)**: Konfigurasikan `GoRouter` untuk menangani navigasi antar halaman dan *redirect* jika pengguna belum login.
6.  **UI (Screens & Widgets)**:
    *   Buat `LoginScreen` dengan validasi form.
    *   Buat `MainScaffold` yang menampung `BottomNavigationBar`.
    *   Kembangkan `HomeScreen` dengan `StreamBuilder` untuk menampilkan daftar tugas realtime dan fungsionalitas filter.
    *   Kembangkan `AddEditTaskScreen` sebagai form untuk menambah/mengedit tugas.
    *   Kembangkan `ProfileScreen` untuk menampilkan info pengguna dan tombol logout.
7.  **Finalisasi**: Hubungkan semua bagian, lakukan format kode, dan pastikan aplikasi berjalan lancar.
