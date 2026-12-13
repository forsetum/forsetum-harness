# Gerbang Kesiapan Implementasi Adaptif — {{PROJECT_NAME}}

> Titik pemeriksaan kesiapan (Readiness Checkpoint) yang mengontrol transisi antara tahap penemuan fakta, perencanaan, dan eksekusi aktif.

## Status Kesiapan Saat Ini: `NOT_READY`

- Status yang Diizinkan: `NOT_READY` (Status bawaan pemblokir), `READY_FOR_PLAN`, `READY_FOR_IMPLEMENTATION`.
- Perubahan status wajib memenuhi seluruh kriteria checklist terkait yang terverifikasi.
- Catat tahap workflow dan otorisasi eksekusi secara terpisah dari nilai readiness ini.
- `READY_FOR_PLAN` mengizinkan penyusunan plan. `READY_FOR_IMPLEMENTATION` memerlukan plan yang disetujui, acceptance criteria yang dapat diuji, dan perintah verifikasi yang tercatat. Kedua nilai ini tidak dengan sendirinya mengotorisasi eksekusi.
- Catat penyelesaian sebagai progres berbukti; jangan menambahkan status penyelesaian ke dalam status readiness.

## Cakupan klaim kesiapan

Secara default klaim kesiapan mencakup seluruh proyek. Untuk membatasi klaim pada satu pekerjaan, tambahkan baris seperti ``- Readiness Scope: `Peluncuran penagihan` ``. Dokumen tetap masuk cakupan kecuali dikecualikan secara eksplisit dalam catatan ini. Gunakan satu baris per dokumen, misalnya ``- Scope Exclusion: `docs/marketing/launch.md` | Penjadwalan kampanye masuk rilis berikutnya``. Gunakan path relatif yang persis dari root repositori dan catat alasannya.

Misi, dokumen inti tata kelola dan referensi, serta plan aktif selalu berlaku. Registri variabel dapat mempertahankan definisi placeholder. Catat setiap risiko material terbuka pada penilaian keamanan dengan ``- Risiko Material: `OPEN` `` beserta dampak dan penanggung jawabnya. Tutup penilaian dengan bukti dan catat keputusan manusia untuk risiko residual yang diterima. Periksa setiap field dan kriteria kesiapan yang wajib untuk pekerjaan tersebut sebelum mengajukan klaim.

---

## 1. Checklist Kesiapan Universal (Semua Proyek)

| Butir Pemeriksaan | Kebutuhan | Status | Bukti / Catatan |
|---|---|---|---|
| Misi Proyek Didefinisikan | `docs/00-overview/mission.md` lengkap | [ ] | Tercantum di mission.md |
| Pemilik Keputusan Dikonfirmasi | `{{DECISION_OWNER}}` teridentifikasi | [ ] | Tercatat di decision-register.md |
| Variabel Inti Terisi | Variabel wajib di `template-variables.md` telah diisi | [ ] | Diperiksa di template-variables.md |
| Protokol Dipahami | Alur kerja agen pada `AGENTS.md` dipatuhi | [ ] | Terverifikasi di AGENTS.md |
| Verifikasi Awal Bersih | Eksekusi skrip baseline lolos tanpa error | [ ] | Output terminal tercatat |
| Penilaian keamanan selesai sebelum perencanaan | Baseline keamanan dan setiap concern modul aktif telah dinilai; ketidakberlakuan disertai alasan | [ ] | Bukti dan risiko dicatat di security-governance.md |
| Kontrol dan verifikasi ditetapkan sebelum implementasi | Risiko yang berlaku dipetakan ke kontrol dan verifikasi; risiko residual material memiliki keputusan manusia tercatat | [ ] | Bukti di security-governance.md dan decision-register.md |

---

## 2. Checklist Kesiapan Modul Domain Aktif

<!-- MODULE_READINESS_START -->
| Butir Pemeriksaan | Modul | Kebutuhan | Status | Bukti / Catatan |
|---|---|---|---|---|
| *None* | Core | Tidak ada checklist modul domain tambahan | [x] | Khusus core |
<!-- MODULE_READINESS_END -->

## Bukti plan untuk `READY_FOR_IMPLEMENTATION`

- Dokumen Plan: `TBD`
- Persetujuan Plan oleh Manusia: `PENDING`
- Acceptance Criteria: `NOT_REVIEWED`
- Perintah Verifikasi: `NOT_RECORDED`
