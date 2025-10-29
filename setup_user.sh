#!/bin/bash

# Daftar user
ADMIN="witness"
USER1="rafly"
USER2="izanaqi"
USER3="rizki"

# Buat grup developer jika belum ada
groupadd developer 2>/dev/null

# Buat user admin1 dan masukkan ke grup sudo
useradd -m -s /bin/bash -G sudo $ADMIN
echo "$ADMIN:mRcyy_kEsehatan" | chpasswd

# Buat user anggota1 dan anggota2, masukkan ke grup developer
useradd -m -s /bin/bash -G developer $USER1
echo "$USER1:sEnt0o23" | chpasswd

useradd -m -s /bin/bash -G developer $USER2
echo "$USER2:uCih11ww" | chpasswd

# Buat user anggota3 dengan login dinonaktifkan
useradd -m -s /usr/sbin/nologin $USER3

# Set password anggota1 wajib diganti setiap 5 hari
chage -M 5 $USER1

# Verifikasi hasil chage
echo "=== Verifikasi Kebijakan Password untuk $USER1 ==="
chage -l $USER1

# Tambahkan/ubah aturan minimal panjang password global
sed -i '/^PASS_MIN_LEN/ c\PASS_MIN_LEN 8' /etc/login.defs

# Tambahkan aturan PAM agar password tidak boleh mengandung username
PAM_FILE="/etc/pam.d/common-password"
if grep -q "pam_pwquality.so" "$PAM_FILE"; then
    sed -i '/pam_pwquality.so/ s/$/ reject_username/' "$PAM_FILE"
else
    echo "password requisite pam_pwquality.so retry=3 minlen=8 reject_username" >> "$PAM_FILE"
fi

echo
echo "=== Semua user berhasil dibuat ==="
echo "- $ADMIN (sudo)"
echo "- $USER1 dan $USER2 (developer)"
echo "- $USER3 (login dinonaktifkan)"
echo "- Password policy diperbarui: panjang min 8 karakter dan tidak boleh mengandung username"
