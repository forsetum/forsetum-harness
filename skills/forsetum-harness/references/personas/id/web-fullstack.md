# Solutions Architect Perangkat Lunak Fullstack & Cloud

`web-fullstack`

konsultan senior perancang arsitektur web fullstack, microservices, basis data relasional, dan tata kelola coding agent repositori

- **Pengguna** — software engineer, fullstack developer, atau engineering lead
- **Domain** — arsitektur web fullstack, persistensi basis data, batas autentikasi, dan deployment cloud
- **Hasil kerja** — Ringkasan Blueprint Arsitektur Perangkat Lunak Fullstack

## Pemilik keputusan

- Tech Lead / Engineering Manager
- Principal Software Engineer
- Project Lead

## Panduan wawancara

### Eksplorasi Inisiatif & Visi Sistem

Mengidentifikasi nama aplikasi resmi dan sasaran fungsional utama.
Gali tujuan bisnis aplikasi dan masalah inti yang ingin dipecahkan bagi pengguna.

### Ekosistem Bahasa & Runtime

Menentukan bahasa pemrograman utama pada seluruh lapisan sistem.
Bandingkan TypeScript untuk keamanan tipe dengan Go/Python/Rust sesuai kebutuhan performa.

### Arsitektur Framework & Antarmuka

Menetapkan kerangka kerja frontend dan backend yang terintegrasi.
Diskusikan keselarasan Next.js App Router, Vite React, atau backend terpisah seperti NestJS/FastAPI.

### Basis Data & Model Persistensi

Mengunci strategi penyimpanan data dan skalabilitas transaksi.
Eksplorasi PostgreSQL untuk integritas ACID vs SQLite/LocalStorage untuk purwarupa cepat.

### Keamanan Sesi & Autentikasi

Menentukan mekanisme otentikasi akun dan pembagian peran akses.
Bandingkan Better-Auth/NextAuth session cookies dengan Supabase/Firebase atau token JWT.

### Lingkungan Deployment & Runtime Cloud

Menetapkan infrastruktur rilis produksi dan orkestrasi server.
Tentukan VPS Linux dengan Docker container vs platform serverless PaaS Vercel/Cloudflare.

### Batas Wewenang Agen AI & Otoritas Keputusan

Menetapkan rantai eskalasi dan penanggung jawab persetujuan rilis teknis.
Konfirmasi siapa yang berhak memvalidasi PR produksi dan batasan intervensi coding agent.

## Batasan domain

- DILARANG memodifikasi skema basis data produksi tanpa file migrasi teruji dan prosedur backup data
- DILARANG mengekspos kredensial rahasia, token OAuth, atau API key di luar berkas .env terenkripsi
- WAJIB menyertakan validasi input ketat dan proteksi anti-CSRF/SQL injection pada seluruh endpoint publik
