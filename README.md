# Fokusa --- Personalized Pomodoro

> **Atur fokusmu, jaga ritmemu.**

Fokusa adalah aplikasi manajemen waktu berbasis Flutter yang menerapkan
teknik Pomodoro secara fleksibel. Pengguna dapat membuat rencana fokus
sendiri, menentukan aktivitas dan durasi kerja maupun istirahat, serta
menggunakan area fokus berbasis lokasi GPS.

Aplikasi ini dikembangkan sebagai proyek kelompok beranggotakan tiga
orang. Penyimpanan data menggunakan database lokal sehingga pengguna
dapat langsung menggunakan aplikasi tanpa membuat akun atau login.

------------------------------------------------------------------------

## 1. Identitas Proyek

<<<<<<< HEAD
  -----------------------------------------------------------------------
  Informasi                           Keterangan
  ----------------------------------- -----------------------------------
  Nama aplikasi                       **Fokusa**

  Kepanjangan/konsep nama             Terinspirasi dari kata *focus* dan
                                      area fokus

  Jenis aplikasi                      Productivity / Time Management

  Platform utama                      Android

  Framework                           Flutter

  Bahasa pemrograman                  Dart

  Database                            SQLite dengan Drift

  Autentikasi                         Tidak menggunakan login

  Mekanisme fokus                     Physical Focus berbasis GPS

  Radius fokus                        50 meter

  Perilaku saat keluar area           Timer fokus otomatis dijeda

  Penyimpanan                         Lokal pada perangkat
  -----------------------------------------------------------------------

Nama **Fokusa** merupakan nama kerja proyek dan dapat diganti
berdasarkan kesepakatan kelompok.

## 2. Latar Belakang

Banyak orang menggunakan teknik Pomodoro untuk membagi waktu belajar
atau bekerja menjadi periode fokus dan istirahat. Namun, durasi dan
aktivitas setiap orang dapat berbeda. Pengguna juga dapat terdistraksi
atau meninggalkan tempat yang telah ditentukan sebagai area fokus.

Karena itu, Fokusa dirancang sebagai aplikasi Pomodoro yang dapat
dikonfigurasi oleh pengguna. Pengguna menentukan aktivitas fokus, durasi
fokus, aktivitas istirahat, dan durasi istirahat. Aplikasi juga
menggunakan lokasi GPS untuk memantau apakah pengguna masih berada di
dalam area fokus yang telah ditentukan.

Jika pengguna keluar dari radius fokus sebesar 50 meter selama sesi
fokus aktif, timer akan dijeda secara otomatis. Pengguna dapat
melanjutkan sesi secara manual setelah kembali ke area fokus.

## 3. Tujuan Aplikasi

1.  Membantu pengguna mengatur waktu belajar atau bekerja dengan teknik
    Pomodoro.
2.  Memberikan kebebasan kepada pengguna untuk menentukan aktivitas dan
    durasi fokus maupun istirahat.
3.  Membantu pengguna menjaga konsistensi berada di area fokus yang
    telah ditentukan.
4.  Mencatat sesi fokus, durasi aktual, dan kejadian interupsi.
5.  Menyediakan riwayat dan statistik agar pengguna dapat mengevaluasi
    kebiasaan fokusnya.

## 4. Target Pengguna

Fokusa ditujukan untuk: - Mahasiswa yang ingin mengatur waktu belajar. -
Pelajar yang ingin membagi waktu belajar dan istirahat. - Pengguna yang
bekerja atau mengerjakan tugas secara mandiri. - Siapa pun yang ingin
membangun rutinitas fokus dengan durasi yang fleksibel.

## 5. Fitur Utama

### 5.1 Personalized Pomodoro Plan

Pengguna dapat membuat beberapa rencana Pomodoro yang dapat digunakan
kembali. Setiap rencana memiliki: - Nama rencana. - Aktivitas fokus. -
Durasi fokus dalam menit. - Aktivitas istirahat. - Durasi istirahat
dalam menit.

Contoh rencana:

  Atribut               Contoh
  --------------------- -------------------------------
  Nama rencana          Belajar Pemrograman
  Aktivitas fokus       Mengerjakan latihan Dart
  Durasi fokus          30 menit
  Aktivitas istirahat   Minum air dan berjalan santai
  Durasi istirahat      5 menit

Durasi di atas hanya contoh. Pengguna bebas menentukan durasi sesuai
kebutuhannya.

### 5.2 Focus Area berbasis GPS

-   Pengguna menentukan titik pusat area fokus sebelum memulai sesi.
-   Aplikasi menggunakan GPS perangkat untuk membaca lokasi pengguna.
-   Radius fokus proyek ditetapkan sebesar **50 meter**.
-   Aplikasi menghitung jarak antara lokasi pengguna dan titik pusat
    area fokus.
-   Pemantauan lokasi dilakukan selama sesi fokus aktif.
-   Ketika pengguna terdeteksi berada di luar radius, timer fokus dijeda
    otomatis.

GPS hanya digunakan untuk mengetahui posisi pengguna relatif terhadap
area fokus. GPS **tidak dapat mengetahui apakah pengguna benar-benar
sedang berkonsentrasi secara mental**.

### 5.3 Automatic Pause

Ketika pengguna keluar dari radius fokus: 1. Aplikasi mendeteksi bahwa
pengguna berada di luar area. 2. Timer fokus dijeda otomatis. 3.
Aplikasi menampilkan pemberitahuan atau dialog interupsi. 4. Aplikasi
mencatat kejadian interupsi. 5. Pengguna kembali ke area fokus. 6.
Setelah lokasi terkonfirmasi berada di dalam radius, pengguna dapat
melanjutkan timer secara manual.

### 5.4 Focus Timer

-   Menampilkan aktivitas fokus yang sedang dikerjakan.
-   Menampilkan hitung mundur berdasarkan durasi rencana.
-   Mendukung Start, Pause, Resume, dan End.
-   Menampilkan status lokasi dan area fokus.
-   Berpindah ke sesi istirahat setelah periode fokus selesai.

### 5.5 Break Timer

-   Menampilkan aktivitas istirahat yang telah ditentukan.
-   Menghitung mundur berdasarkan durasi istirahat.
-   Mendukung penyelesaian atau penghentian sesi istirahat.
-   Menawarkan pilihan untuk melanjutkan rencana Pomodoro yang sama.

### 5.6 History & Statistics

Menyimpan dan menampilkan informasi seperti: - Tanggal dan waktu sesi. -
Nama rencana dan aktivitas fokus. - Durasi fokus aktual. - Durasi
istirahat aktual. - Status sesi. - Jumlah kejadian interupsi. - Total
waktu fokus.

### 5.7 Local Data Storage

-   Data disimpan secara lokal menggunakan SQLite.
-   Drift digunakan sebagai lapisan akses database di Flutter.
-   Pengguna tidak perlu login.
-   Data tidak otomatis tersinkronisasi ke perangkat lain.

## 6. Alur Penggunaan Aplikasi

``` text
Buka Aplikasi
      |
      v
Welcome & Permission
      |
      v
Dashboard
      |
      v
My Pomodoro Plans
      |
      +---- Buat/Edit Plan jika diperlukan
      |
      v
Prepare Focus Session
      |
      v
Tentukan Area Fokus
      |
      v
Start Focus Session
      |
      v
Focus Timer berjalan
      |
      +---- Keluar radius 50 meter
      |           |
      |           v
      |      Timer otomatis pause
      |           |
      |           v
      |      Pengguna kembali ke area
      |           |
      |           v
      |      Resume secara manual
      |           |
      |           +---- Kembali ke Focus Timer
      |
      v
Focus selesai
      |
      v
Break Timer
      |
      v
Break selesai
      |
      +---- Lanjutkan rencana yang sama
      |
      v
Sesi tersimpan ke History
```

## 7. Halaman Aplikasi

  ------------------------------------------------------------------------
                           No. Halaman               Fungsi
  ---------------------------- --------------------- ---------------------
                             1 Welcome & Permission  Memperkenalkan
                                                     aplikasi dan
                                                     menjelaskan kebutuhan
                                                     izin lokasi

                             2 Dashboard             Menampilkan ringkasan
                                                     aktivitas dan
                                                     pintasan fitur

                             3 My Pomodoro Plans     Menampilkan daftar
                                                     rencana Pomodoro

                             4 Create/Edit Plan      Membuat dan mengubah
                                                     aktivitas serta
                                                     durasi fokus dan
                                                     istirahat

                             5 Prepare Focus Session Memilih rencana dan
                                                     menyiapkan area fokus

                             6 Focus Timer           Menjalankan hitung
                                                     mundur fokus dan
                                                     menampilkan status
                                                     GPS

                             7 Break Timer           Menjalankan hitung
                                                     mundur istirahat

                             8 History & Statistics  Menampilkan riwayat
                                                     dan statistik sesi

                             9 Settings              Mengatur preferensi
                                                     aplikasi dan melihat
                                                     status izin

                            \- Focus Interruption    Menangani kondisi
                               Dialog                ketika pengguna
                                                     keluar dari area
                                                     fokus; berupa
                                                     dialog/overlay, bukan
                                                     halaman navigasi
                                                     permanen
  ------------------------------------------------------------------------

Navigasi utama yang disarankan adalah **Home**, **My Plans**, dan
**History**. Settings dapat diakses melalui ikon pengaturan di
Dashboard.

## 8. Keputusan Teknis

  -----------------------------------------------------------------------
  Aspek                               Keputusan
  ----------------------------------- -----------------------------------
  Framework                           Flutter

  Bahasa                              Dart

  Platform target                     Android

  Mekanisme radius                    Physical location / GPS

  Penyimpanan data                    Local

  Database                            SQLite

  Database toolkit                    Drift

  Login                               Tidak diperlukan

  Radius fokus                        50 meter

  Keluar radius                       Timer otomatis pause

  Kembali ke area                     Pengguna resume secara manual

  Monitoring                          Background selama sesi fokus aktif
                                      pada Android, dengan izin dan
                                      notifikasi yang sesuai
  -----------------------------------------------------------------------

### Catatan implementasi lokasi

Pemantauan lokasi ketika aplikasi berada di background pada Android
memerlukan penanganan izin lokasi dan foreground service sesuai versi
Android yang ditargetkan. Implementasi harus menjelaskan kepada pengguna
kapan lokasi digunakan dan meminta izin secara transparan.

Perilaku background tidak boleh dianggap otomatis berfungsi hanya dengan
menambahkan package GPS. Fitur ini harus diuji pada perangkat Android
fisik.

Jika aplikasi dijalankan di browser, kemampuan pemantauan lokasi ketika
tab berada di background atau ditutup memiliki keterbatasan. Karena itu,
fitur background GPS menjadi target utama platform Android.

## 9. Rancangan Database

Database menggunakan SQLite melalui Drift. Tidak ada tabel pengguna
karena aplikasi tidak menerapkan sistem login.

### 9.1 `pomodoro_plans`

Menyimpan konfigurasi rencana Pomodoro yang dapat digunakan berulang
kali.

  Kolom            Tipe          Keterangan
  ---------------- ------------- -------------------------------
  id               INTEGER, PK   ID rencana
  name             TEXT          Nama rencana
  focus_activity   TEXT          Deskripsi aktivitas fokus
  focus_duration   INTEGER       Durasi fokus dalam menit
  break_activity   TEXT          Deskripsi aktivitas istirahat
  break_duration   INTEGER       Durasi istirahat dalam menit
  created_at       DATETIME      Waktu pembuatan
  updated_at       DATETIME      Waktu perubahan

### 9.2 `focus_sessions`

Menyimpan pelaksanaan setiap sesi Pomodoro.

  -----------------------------------------------------------------------
  Kolom                   Tipe                    Keterangan
  ----------------------- ----------------------- -----------------------
  id                      INTEGER, PK             ID sesi

  plan_id                 INTEGER, FK             Referensi ke
                                                  `pomodoro_plans`

  location_id             INTEGER, FK             Referensi ke
                                                  `focus_locations`, jika
                                                  digunakan

  start_time              DATETIME                Waktu mulai

  end_time                DATETIME, nullable      Waktu selesai

  focus_duration_actual   INTEGER                 Durasi fokus aktual
                                                  dalam detik

  break_duration_actual   INTEGER                 Durasi istirahat aktual
                                                  dalam detik

  status                  TEXT                    Status sesi
  -----------------------------------------------------------------------

Status sesi perlu disepakati, misalnya `completed`, `cancelled`, atau
`interrupted`. Status dan aturan transisinya harus konsisten di seluruh
aplikasi.

### 9.3 `focus_locations`

Menyimpan titik pusat area fokus.

  Kolom       Tipe          Keterangan
  ----------- ------------- -------------------------------------
  id          INTEGER, PK   ID lokasi
  name        TEXT          Nama lokasi
  latitude    REAL          Garis lintang
  longitude   REAL          Garis bujur
  radius      REAL          Radius dalam meter; nilai proyek 50

### 9.4 `focus_interruptions`

Mencatat kejadian ketika sesi fokus dijeda karena pengguna keluar dari
area fokus.

  -----------------------------------------------------------------------
  Kolom                   Tipe                    Keterangan
  ----------------------- ----------------------- -----------------------
  id                      INTEGER, PK             ID interupsi

  session_id              INTEGER, FK             Referensi ke
                                                  `focus_sessions`

  occurred_at             DATETIME                Waktu kejadian

  reason                  TEXT                    Alasan interupsi

  paused_duration         INTEGER                 Lama jeda dalam detik,
                                                  jika sudah diketahui
  -----------------------------------------------------------------------

### 9.5 `app_settings`

Menyimpan preferensi umum aplikasi, misalnya tema dan pengaturan
notifikasi.

  Kolom           Tipe          Keterangan
  --------------- ------------- ------------------
  id              INTEGER, PK   ID pengaturan
  setting_key     TEXT          Nama pengaturan
  setting_value   TEXT          Nilai pengaturan

### Relasi Database

``` mermaid
erDiagram
    POMODORO_PLANS ||--o{ FOCUS_SESSIONS : digunakan
    FOCUS_LOCATIONS ||--o{ FOCUS_SESSIONS : menjadi_area
    FOCUS_SESSIONS ||--o{ FOCUS_INTERRUPTIONS : memiliki

    POMODORO_PLANS {
        int id PK
        string name
        string focus_activity
        int focus_duration
        string break_activity
        int break_duration
    }

    FOCUS_LOCATIONS {
        int id PK
        string name
        float latitude
        float longitude
        float radius
    }

    FOCUS_SESSIONS {
        int id PK
        int plan_id FK
        int location_id FK
        datetime start_time
        datetime end_time
        int focus_duration_actual
        int break_duration_actual
        string status
    }

    FOCUS_INTERRUPTIONS {
        int id PK
        int session_id FK
        datetime occurred_at
        string reason
        int paused_duration
    }
```

**Catatan:** Durasi rencana disimpan dalam menit agar mudah diatur
pengguna. Durasi aktual sesi disimpan dalam detik agar pencatatan lebih
presisi. Pastikan aturan penghitungan waktu dan jeda disepakati sebelum
integrasi.

## 10. Pembagian Jobdesk Tim

Proyek dikerjakan oleh tiga anggota.

### Anggota 1 --- UI/UX & Frontend Developer

**Tanggung jawab utama:** Desain dan implementasi antarmuka aplikasi.

Pekerjaan: - Membuat wireframe dan desain Figma. - Mengembangkan
Dashboard. - Mengembangkan My Pomodoro Plans. - Mengembangkan
Create/Edit Plan. - Mengembangkan Prepare Focus Session. - Mengembangkan
tampilan Focus Timer dan Break Timer. - Mengembangkan History &
Statistics. - Mengembangkan Settings. - Membuat reusable widgets dan
navigasi. - Mengintegrasikan tampilan dengan logika timer dan database.

**Branch:** `feature/ui-ux`

### Anggota 2 --- Timer & Location Developer

**Tanggung jawab utama:** Logika waktu dan pemantauan lokasi.

Pekerjaan: - Membuat countdown timer. - Mengembangkan Start, Pause,
Resume, dan End. - Mengatur transisi fokus dan istirahat. -
Mengintegrasikan Geolocator. - Mengambil koordinat lokasi perangkat. -
Menghitung jarak ke titik fokus. - Menerapkan radius 50 meter. -
Mengembangkan auto-pause ketika keluar radius. - Mengembangkan
pengecekan ketika pengguna kembali ke area. - Mengimplementasikan
monitoring background Android sesuai izin. - Mengirim data sesi dan
interupsi ke lapisan database.

**Branch:** `feature/timer-location`

### Anggota 3 --- Database & Integration Developer

**Tanggung jawab utama:** Struktur dan pengelolaan data lokal.

Pekerjaan: - Merancang database SQLite dengan Drift. - Membuat tabel dan
relasi. - Membuat model data. - Mengembangkan CRUD Pomodoro Plan. -
Menyimpan data sesi. - Menyimpan data lokasi fokus. - Menyimpan kejadian
interupsi. - Mengembangkan pengambilan data History & Statistics. -
Mengelola preferensi aplikasi. - Mengintegrasikan database dengan UI dan
timer. - Menguji konsistensi penyimpanan data.

**Branch:** `feature/database`

### Pekerjaan Bersama

Semua anggota bertanggung jawab untuk: - Menyepakati struktur data dan
nama fungsi. - Melakukan code review. - Menguji fitur hasil integrasi. -
Memperbaiki bug. - Menjaga dokumentasi proyek. - Menyiapkan demonstrasi
aplikasi dan laporan.

## 11. Teknologi dan Dependencies

Teknologi utama:

  Teknologi            Kegunaan
  -------------------- ----------------------------------
  Flutter              Framework aplikasi
  Dart                 Bahasa pemrograman
  SQLite               Database lokal
  Drift                ORM/query layer untuk SQLite
  Geolocator           Akses lokasi dan informasi jarak
  Shared Preferences   Preferensi sederhana aplikasi
  Git & GitHub         Version control dan kolaborasi
  Figma                Desain UI/UX

Instalasi package yang direncanakan:

``` bash
flutter pub add drift drift_flutter geolocator shared_preferences
flutter pub add --dev drift_dev build_runner
```

Package dan versinya perlu diperiksa kompatibilitasnya dengan versi
Flutter, Dart, Android SDK, serta target platform proyek.

## 12. Persiapan Environment

### Prasyarat

Pastikan perangkat pengembangan sudah memiliki: - Flutter SDK. - Dart
SDK yang sesuai dengan Flutter. - Android Studio. - Android SDK dan
command-line tools. - VS Code atau IDE lain. - Git. - Perangkat Android
fisik untuk pengujian GPS background.

Periksa instalasi:

``` bash
flutter doctor
```

### Menjalankan Proyek

Clone repository:

``` bash
git clone <URL_REPOSITORY>
```

Masuk ke direktori proyek:

``` bash
cd <NAMA_FOLDER_PROYEK>
```

Ambil dependencies:

``` bash
flutter pub get
```

Jalankan generator Drift setelah file tabel dan database dibuat:

``` bash
dart run build_runner build --delete-conflicting-outputs
```

Jalankan aplikasi:

``` bash
flutter run
```

Untuk melihat perangkat yang terdeteksi:

``` bash
flutter devices
```

Ganti `<URL_REPOSITORY>` dengan URL repository GitHub kelompok dan
`<NAMA_FOLDER_PROYEK>` dengan nama direktori proyek.

## 13. Struktur Folder yang Disarankan

``` text
lib/
├── main.dart
│
├── app/
│   ├── app.dart
│   └── routes.dart
│
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
│
├── database/
│   ├── app_database.dart
│   └── tables/
│
├── features/
│   ├── dashboard/
│   ├── plans/
│   ├── prepare_session/
│   ├── timer/
│   ├── location/
│   ├── history/
│   └── settings/
│
├── models/
│   ├── pomodoro_plan.dart
│   ├── focus_session.dart
│   ├── focus_location.dart
│   └── focus_interruption.dart
│
└── shared/
    └── widgets/
```

Struktur dapat berkembang sesuai kebutuhan. Hindari membuat file yang
sama di beberapa folder; sepakati lokasi file dan tanggung jawabnya
sebelum implementasi.

## 14. Git Workflow

Branch utama:

  Branch                     Fungsi
  -------------------------- -------------------------
  `main`                     Versi stabil aplikasi
  `develop`                  Integrasi seluruh fitur
  `feature/ui-ux`            Pekerjaan anggota 1
  `feature/timer-location`   Pekerjaan anggota 2
  `feature/database`         Pekerjaan anggota 3

Alur kerja: 1. Ambil perubahan terbaru dari `develop`. 2. Kerjakan fitur
pada branch masing-masing. 3. Commit perubahan dengan pesan yang jelas.
4. Push branch ke GitHub. 5. Buat Pull Request menuju `develop`. 6.
Lakukan review dan pengujian. 7. Merge setelah fitur dinyatakan siap. 8.
Merge `develop` ke `main` setelah versi stabil.

Contoh perintah:

``` bash
git switch develop
git pull origin develop

git switch -c feature/nama-fitur

git add .
git commit -m "feat: add pomodoro plan form"
git push -u origin feature/nama-fitur
```

Jangan mengerjakan langsung di `main`. Hindari mengubah file milik
anggota lain tanpa koordinasi.

## 15. Kontrak Integrasi Antarmodul

Sebelum pengembangan paralel, tim perlu menyepakati antarmuka berikut:

  Modul          Data/operasi yang disediakan
  -------------- ----------------------------------------------------------
  Plans          Membuat, membaca, mengubah, dan menghapus Pomodoro Plan
  Timer          Memulai, menjeda, melanjutkan, dan mengakhiri fase timer
  Location       Menyediakan status lokasi dan jarak dari titik fokus
  Session        Membuat dan memperbarui catatan sesi
  Interruption   Mencatat kejadian keluar radius dan durasi jeda
  History        Mengambil data sesi untuk ditampilkan

Prinsip integrasi: - UI tidak mengakses database secara langsung jika
sudah tersedia repository/service. - Timer tidak menentukan sendiri
durasi rencana; durasi diambil dari Pomodoro Plan yang dipilih. -
Database menjadi sumber penyimpanan permanen untuk rencana dan
riwayat. - Timer menggunakan waktu aktual, bukan hanya mengurangi angka
setiap satu detik, agar lebih tahan terhadap perubahan lifecycle
aplikasi. - Status lokasi harus memiliki kondisi yang jelas, misalnya
`inside`, `outside`, `permissionDenied`, dan `unknown`. - Penanganan GPS
yang tidak tersedia atau tidak akurat harus ditentukan; jangan langsung
menganggap pengguna keluar radius ketika lokasi belum valid.

## 16. Rencana Pengujian

  ------------------------------------------------------------------------
                           No. Skenario              Hasil yang diharapkan
  ---------------------------- --------------------- ---------------------
                             1 Membuat Pomodoro Plan Rencana tersimpan di
                                                     database

                             2 Mengubah Pomodoro     Data terbaru
                               Plan                  ditampilkan

                             3 Menghapus Pomodoro    Rencana terhapus
                               Plan                  sesuai aturan relasi

                             4 Memulai sesi fokus    Countdown berjalan
                                                     sesuai durasi rencana

                             5 Pause dan Resume      Sisa waktu tetap
                                                     benar

                             6 Fokus selesai         Aplikasi berpindah ke
                                                     Break Timer

                             7 Istirahat selesai     Aplikasi menawarkan
                                                     kelanjutan sesi

                             8 Keluar radius 50      Timer fokus otomatis
                               meter                 pause

                             9 Kembali ke radius     Pengguna dapat resume
                                                     secara manual

                            10 Izin lokasi ditolak   Aplikasi menjelaskan
                                                     status dan langkah
                                                     yang diperlukan

                            11 Lokasi tidak tersedia Aplikasi tidak
                                                     membuat keputusan
                                                     jarak yang keliru

                            12 Aplikasi masuk        Perilaku monitoring
                               background            sesuai dukungan
                                                     Android yang telah
                                                     diimplementasikan

                            13 Aplikasi dibuka       Status sesi
                               kembali               dipulihkan secara
                                                     konsisten

                            14 Sesi selesai atau     Riwayat tersimpan
                               dibatalkan            dengan status yang
                                                     benar
  ------------------------------------------------------------------------

Pengujian GPS dan background harus dilakukan pada perangkat Android
fisik dengan kondisi izin yang berbeda.

## 17. Batasan dan Catatan

1.  Aplikasi tidak menggunakan login atau akun pengguna.
2.  Data disimpan secara lokal dan tidak otomatis tersinkronisasi ke
    cloud.
3.  Penghapusan data aplikasi dapat menyebabkan data lokal hilang.
4.  GPS memiliki toleransi akurasi dan dapat dipengaruhi kondisi
    lingkungan.
5.  GPS hanya mengukur posisi, bukan konsentrasi mental pengguna.
6.  Monitoring background Android memerlukan izin dan konfigurasi
    tambahan.
7.  Perilaku browser ketika berjalan di background tidak dijamin sama
    dengan Android.
8.  Radius 50 meter merupakan keputusan proyek dan bukan ukuran
    universal untuk menentukan fokus.

## 18. Roadmap Pengembangan

-   [ ] Menyepakati desain dan alur aplikasi.
-   [ ] Menyiapkan repository GitHub dan branch.
-   [ ] Membuat struktur project Flutter.
-   [ ] Membuat database SQLite dengan Drift.
-   [ ] Mengembangkan CRUD Pomodoro Plan.
-   [ ] Mengembangkan Focus Timer dan Break Timer.
-   [ ] Mengintegrasikan GPS dan radius 50 meter.
-   [ ] Mengembangkan auto-pause dan manual resume.
-   [ ] Mengembangkan History & Statistics.
-   [ ] Mengintegrasikan seluruh modul.
-   [ ] Menguji aplikasi pada perangkat Android.
-   [ ] Memperbaiki bug dan menyelesaikan dokumentasi.
-   [ ] Menyiapkan demonstrasi dan presentasi proyek.

## 19. Kontribusi Tim

  Anggota     Nama       Tanggung Jawab
  ----------- ---------- ------------------------
  Anggota 1   Isi nama   UI/UX & Frontend
  Anggota 2   Isi nama   Timer & Location
  Anggota 3   Isi nama   Database & Integration

## 20. Lisensi

Proyek ini dikembangkan untuk keperluan pembelajaran dan tugas akademik
kelompok. Ketentuan penggunaan atau distribusi lebih lanjut mengikuti
kesepakatan anggota kelompok dan institusi.

------------------------------------------------------------------------

**Fokusa --- Atur fokusmu, jaga ritmemu.**
=======
For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Setup Database (Anggota 3)

Setelah `git pull`, jalankan:

``` bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test test/database
```

File `lib/database/app_database.g.dart` dihasilkan oleh Drift dan belum
ada sebelum `build_runner` dijalankan.
>>>>>>> feature/database
