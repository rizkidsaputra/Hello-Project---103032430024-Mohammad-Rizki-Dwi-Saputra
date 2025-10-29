<h1 align="center">📁 Hello Project - 103032430024 Mohammad Rizki Dwi Saputra</h1>
<p align="center">
  <strong>Repositori latihan penggunaan GitHub untuk tugas mata kuliah</strong><br>
  Berisi salah satu Tugas Besar yang pernah dikerjakan: <em>Simulasi Server Infrastruktur Internal Terpadu (1 VM)</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Dalam%20Pengujian-brightgreen?style=flat-square"/>
  <img src="https://img.shields.io/badge/Bahasa-Bash-blue?style=flat-square&logo=gnubash"/>
  <img src="https://img.shields.io/badge/Platform-Ubuntu-orange?style=flat-square&logo=ubuntu"/>
</p>

---

## 🧩 Deskripsi Proyek

Repositori ini dibuat untuk memenuhi tugas penggunaan **tools repository Git (GitHub)**.  
Isi repositori merupakan salah satu Tugas Besar yang telah dikerjakan sebelumnya, yaitu:

> **Simulasi Server Infrastruktur Internal Terpadu dalam 1 Mesin Virtual (VM)**  
> Tugas Besar Pemeliharaan & Administrasi Teknologi Informasi

Proyek ini mensimulasikan pembangunan **server internal organisasi kecil** menggunakan **Ubuntu Server** dalam satu VM, mencakup manajemen akun, DNS internal, folder sharing, monitoring otomatis, dan audit log.

---

## ⚙️ Komponen Tugas Besar

| Komponen | Deskripsi |
|-----------|------------|
| 👤 **Manajemen Akun & Login Policy** | Script `setup_user.sh` untuk membuat akun, grup, dan kebijakan login otomatis |
| 📂 **Folder Sharing + Permission** | Direktori `/srv/projects` digunakan untuk berbagi data antar user dengan hak akses terkontrol |
| 🌐 **DNS Internal (BIND9)** | Server DNS lokal `corpX.local` digunakan untuk resolusi nama di jaringan internal |
| 📊 **Monitoring Otomatis** | Script `monitoring.sh` mencatat performa CPU, RAM, dan Disk setiap 10 menit dengan `cron` |
| 🔒 **Audit Log** | Script `audit.sh` mencatat aktivitas login dan login gagal sebagai audit keamanan sistem |

---

## 🧠 Arsitektur Sistem

```
+---------------------------------------------------+
|                Ubuntu Server (VM)                 |
|---------------------------------------------------|
|  👥 User Management (setup_user.sh)               |
|  📁 Folder Sharing (/srv/projects)                |
|  🌐 DNS Server (BIND9)                            |
|  📈 Monitoring (monitoring.sh + cron)             |
|  🔐 Audit Log (audit.sh)                          |
+---------------------------------------------------+
```

---

## 🚀 Langkah Penggunaan Git (Tugas)

1. **Buat repository baru** di GitHub dengan nama:  
   `Hello Project - 103032430024 Mohammad Rizki Dwi Saputra`
2. **Clone repository** ke komputer lokal:
   ```bash
   git clone https://github.com/username/Hello-Project-103032430024-Mohammad-Rizki-Dwi-Saputra.git
   cd Hello-Project-103032430024-Mohammad-Rizki-Dwi-Saputra
   ```
3. **Salin file Tugas Besar** ke folder repository hasil clone.
4. **Commit & Push pertama:**
   ```bash
   git add .
   git commit -m "first commit"
   git push origin main
   ```
5. **Ubah salah satu file** menambahkan comment di README.md:
   ```bash
   git add .
   git commit -m "second commit"
   git push origin main
   ```
6. **Buka menu Commits** di GitHub dan lakukan screenshot hasil push (harus terlihat username, nama repo, dan daftar commit).

---

ditambahkan melalui second commit

## 📄 Dokumentasi Tugas Besar

📘 File laporan lengkap:  
**[`Laporan Simulasi Server Infrastruktur Internal Terpadu.pdf`](./Laporan%20Simulasi%20Server%20Infrastruktur%20Internal%20Terpadu%201%20Mesin%20Virtual%20(VM).pdf)**

Berisi:
- Latar belakang, tujuan, dan metodologi  
- Langkah-langkah konfigurasi tiap layanan  
- Hasil pengujian dan kesimpulan proyek

---

## 👥 Anggota Kelompok 5

| Nama Lengkap | NIM |
|---------------|-----|
| Muhammad Rafly Al Farizky | 103032430007 |
| Mohammad Rizki Dwi Saputra | 103032430024 |
| Izanaqi Ajwad Albar | 103032400028 |
| Witness Moses Simanjuntak | 103032430005 |

---

