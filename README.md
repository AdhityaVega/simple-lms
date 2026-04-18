# Simple LMS - Project Setup

Project ini adalah inisialisasi lingkungan pengembangan (development environment) untuk sistem **Simple LMS** menggunakan Docker, Django, dan PostgreSQL.

## 🚀 Kriteria Project
Project ini memenuhi standar penilaian berikut:
- **Dockerization**: Menggunakan Docker Compose dengan dua layanan (web & database).
- **Web Server**: Django dapat diakses melalui port 8000.
- **Database**: PostgreSQL terintegrasi dan berfungsi sebagai penyimpanan utama.
- **Structure**: Mengikuti best practice pemisahan file konfigurasi (`config/`) dan environment variables (`.env`).

---

## 🛠️ Cara Menjalankan Project

Ikuti langkah-langkah di bawah ini untuk menjalankan project di lingkungan lokal Anda:

1.  **Persiapan Berkas**:
    Pastikan Anda sudah menginstal Docker dan Docker Compose. Duplikat file `.env.example` menjadi file `.env`.
    ```bash
    cp .env.example .env
    ```

2.  **Build dan Run Container**:
    Jalankan perintah berikut untuk membangun image dan menjalankan layanan di latar belakang:
    ```bash
    docker-compose up -d --build
    ```

3.  **Migrasi Database**:
    Setelah container berjalan, lakukan migrasi untuk menyiapkan tabel database PostgreSQL:
    ```bash
    docker-compose exec web python manage.py migrate
    ```

4.  **Akses Aplikasi**:
    Buka browser Anda dan akses aplikasi melalui alamat:
    [http://localhost:8000](http://localhost:8000)

---

## 🔑 Penjelasan Environment Variables

Variabel lingkungan dikelola melalui file `.env` untuk menjaga keamanan data sensitif:

| Variabel | Penjelasan |
| :--- | :--- |
| `SECRET_KEY` | Kunci keamanan unik untuk enkripsi Django. |
| `DEBUG` | Mengatur mode debug (`True` untuk pengembangan). |
| `POSTGRES_DB` | Nama database yang digunakan di dalam PostgreSQL. |
| `POSTGRES_USER` | Username untuk otentikasi database. |
| `POSTGRES_PASSWORD` | Kata sandi untuk otentikasi database. |
| `POSTGRES_HOST` | Alamat host database (diisi `db` sesuai service Docker). |
| `POSTGRES_PORT` | Port default PostgreSQL (5432). |

---

## 📁 Struktur Project

Struktur folder ini dirancang mengikuti praktik terbaik Django:
```text
simple-lms/
├── config/             # Folder konfigurasi utama (settings, urls, wsgi)
├── docker-compose.yml  # Konfigurasi orkestrasi container
├── Dockerfile          # Instruksi pembuatan image Python
├── .env                # Variabel lingkungan (lokal/rahasia)
├── .env.example        # Contoh format variabel lingkungan
├── manage.py           # Utilitas command-line Django
├── requirements.txt    # Daftar dependensi Python
└── README.md           # Dokumentasi project
```

---

## 📸 Screenshot Hasil

![Django Welcome Page](ss.png)