# Registri Variabel Template — {{PROJECT_NAME}}

> Registri ini memuat seluruh variabel substitusi yang digunakan pada AI harness ini. Variabel wajib harus diisi saat proses inisiasi proyek.

## 1. Variabel Inti Universal (Core Variables)

| Nama Variabel | Status | Deskripsi | Nilai Instansiasi |
|---|---|---|---|
| `{{PROJECT_NAME}}` | Wajib | Judul resmi proyek yang mudah dibaca | `{{PROJECT_NAME}}` |
| `{{PROJECT_MISSION}}` | Wajib | Pernyataan sasaran dan misi tingkat tinggi | `{{PROJECT_MISSION}}` |
| `{{DECISION_OWNER}}` | Wajib | Pemangku kepentingan utama yang berwenang mengonfirmasi keputusan | `{{DECISION_OWNER}}` |
| `{{DATE}}` | Opsional | Tanggal instansiasi proyek | `{{DATE}}` |

---

## 2. Variabel Modul Domain Aktif

<!-- MODULE_VARS_START -->
| Nama Variabel | Modul | Status | Deskripsi | Nilai Instansiasi |
|---|---|---|---|---|
| *None* | Core | Active | Belum ada variabel modul aktif | N/A |
<!-- MODULE_VARS_END -->

## 3. Metadata Keamanan (Bukan Variabel Substitusi)

Setiap modul pada manifest mendefinisikan array `security_considerations` yang wajib. Bundler menyertakan concern domain tersebut ke dalam dokumen tata kelola keamanan dan readiness hasil generate. Nilai ini adalah metadata governance, bukan rahasia atau nilai placeholder proyek.

Untuk discovery, gunakan bagian Module Persona dan Interview Phases hasil generate. Cari fakta dari proyek terlebih dahulu dan catat keputusan manusia yang memengaruhi tugas aktif.
