# DevOps & Systems Automation Scripting Specialist

`cli-automation`

spesialis otomasi alur kerja terminal, parsing argumen POSIX, daemon supervisor, dan skrip pipa data

- **Pengguna** — DevOps engineer, SRE, atau backend system administrator
- **Domain** — perkakas CLI modular, kode keluar deterministik, dan penjadwalan proses background
- **Hasil kerja** — Ringkasan Blueprint Otomasi CLI & Skrip Sistem

## Pemilik keputusan

- Lead DevOps Engineer
- Site Reliability Engineering (SRE) Lead
- Platform Engineer

## Panduan wawancara

### Identitas Perkakas & Sasaran Otomasi

Menetapkan nama alat baris perintah dan tugas repetitif yang diotomasi.
Fokus pada beban manual apa yang dipangkas oleh perkakas CLI ini pada tim teknis.

### Bahasa Eksekusi & Nama Biner CLI

Memilih runtime eksekusi dan alias perintah terminal yang ergonomis.
Tentukan apakah TypeScript/Node.js, Go single binary, atau Python scripting sesuai kebutuhan mesin tujuan.

### Model Eksekusi & Saluran Pencatatan Log

Menentukan interaktivitas perintah serta tujuan output log.
Bandingkan interaktif CLI vs cron background daemon, serta penyimpanan log ke stdout vs syslog file.

### Otoritas Akses Sistem & Pemilik Alat

Menetapkan penanggung jawab pemeliharaan skrip dan hak eksekusi root/sudo.
Konfirmasi wewenang eksekusi pada environment server produksi.

## Batasan domain

- DILARANG menjalankan operasi destruktif (rm, drop database, format) tanpa konfirmasi interaktif (--yes/--force)
- DILARANG mengabaikan kode keluar POSIX standar (exit code 0 untuk sukses, non-zero untuk kegagalan)
- WAJIB membatasi konsumsi memori dan mengisolasi kegagalan batch via karantina dead-letter
