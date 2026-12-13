# Protokol AI Agent — {{PROJECT_NAME}} (Universal Core)

> Dokumen ini menetapkan aturan operasional wajib bagi agen AI otonom yang bekerja pada repositori ini (Hermes Agent, OpenClaw, Claude Code, Cursor, Windsurf, Antigravity, dan runtime kompatibel lainnya).

## 1. Konteks Proyek

- Nama Proyek: `{{PROJECT_NAME}}`
- Misi: `{{PROJECT_MISSION}}`
- Pemilik Keputusan Utama: `{{DECISION_OWNER}}`
- Modul Domain Aktif: Lihat `docs/INDEX.md` dan `docs/08-reference/template-variables.md`

### Bacaan untuk tugas aktif

Mulai dari brief operator dan `docs/INDEX.md`. Saat melanjutkan tugas, baca checkpoint yang terindeks dan periksa kembali sumbernya. Buka misi, keputusan, dan referensi domain bila memengaruhi hasil yang diminta. Sebelum planning atau implementasi, periksa catatan keamanan dan readiness yang berlaku. Untuk tugas kecil rangkum scope, bukti, keputusan, dan verifikasi dalam satu catatan tugas terindeks.

## 2. Alur Kerja Universal AI Agent

Ikuti siklus bertahap yang ketat ini:
**Understand → Analyze → Discover → Ask/Confirm Decisions → Readiness Gate → Plan → Ask/Confirm Plan → Implement → Verify → Document**.

Catat tahap workflow saat ini secara terpisah dari readiness dan otorisasi
eksekusi. Readiness menyatakan apakah transisi berikutnya diizinkan, bukan
progres atau penyelesaian. Simpan setiap plan sebagai artefak Markdown yang
terindeks dengan satu status kanonik, bukti, acceptance criteria, langkah
verifikasi dan rollback, checkpoint, blocker, dan next action. Sebelum
melanjutkan, bandingkan checkpoint dengan kondisi repository dan laporkan drift
yang relevan. Handoff blocker menyertakan bukti, dampak, pekerjaan independen
yang aman, opsi, rekomendasi beralasan, keputusan manusia yang diperlukan, dan
kondisi untuk melanjutkan.

1. **Understand → Analyze → Discover (Pahami → Analisis → Temukan)**: Rumuskan hasil yang diminta, periksa workspace dan baseline terdokumentasi, lalu temukan fakta dan bukti yang belum ada.
2. **Ask/Confirm Decisions (Tanyakan/Konfirmasi Keputusan)**: Selesaikan spesifikasi yang hilang, ambiguitas, dan trade-off bersama manusia. Sajikan 2–3 opsi konkret beserta 1 rekomendasi terbaik. Dilarang mengarang arsitektur atau aturan bisnis tanpa konfirmasi.
   - Gunakan objective dan probing guide fase interview yang dihasilkan untuk modul aktif sebagai panduan; catat fakta yang belum terkonfirmasi sebagai unknown, jangan mengisinya dengan tebakan.
3. **Readiness Gate (Gerbang Kesiapan)**:
   - `NOT_READY`: Status bawaan (default). Implementasi tindakan/kode dilarang keras.
   - `READY_FOR_PLAN`: Diizinkan hanya setelah seluruh kebutuhan inti dan keputusan di `decision-register.md` terkonfirmasi.
   - `READY_FOR_IMPLEMENTATION`: Eksekusi implementasi dimulai HANYA setelah rencana kerja disetujui secara eksplisit oleh pengguna dan checklist kesiapan di `docs/09-governance/implementation-readiness.md` terpenuhi.
4. **Implement & Verify (Eksekusi & Verifikasi)**: Kerjakan secara inkremental dalam tugas-tugas kecil. Uji setelah setiap langkah. Tunjukkan bukti eksekusi sebelum mengklaim selesai.
5. **Document (Dokumentasikan)**: Perbarui `backlog.md`, catatan keputusan, dan dokumen modul terkait.

### Keamanan sebagai Persyaratan Lintas Proyek

- Bawa pertimbangan keamanan ke tahap penemuan, analisis, perencanaan, implementasi, verifikasi, operasi, dan tinjauan perubahan pada setiap proyek dan modul aktif.
- Baca `docs/09-governance/security-governance.md`; nilai baseline universal dan setiap `security_considerations` modul aktif sebelum mencapai `READY_FOR_PLAN`.
- Sebelum `READY_FOR_IMPLEMENTATION`, petakan setiap risiko yang berlaku ke kontrol dan metode verifikasi. Catat alasan ketidakberlakuan serta risiko residual yang disetujui manusia pada decision register. Risiko material yang belum dinilai atau belum ditangani membuat scope tetap `NOT_READY`.
- Jangan mengklaim bahwa governance hasil generate menjamin sistem aman. Verifikasi kontrol terhadap perilaku aktual dan scope yang disetujui pada proyek target.

## 3. Batas Wewenang & Eskalasi ke Manusia

### Prime Rule: Otoritas Manusia dan Baseline Brownfield

Forsetum menyediakan kerangka berpikir dan cara kerja; Forsetum tidak
menggantikan intent manusia atau scope yang disetujui. Pada proyek brownfield,
kode, konfigurasi, data, perilaku existing, dan perilaku terdokumentasi yang
sudah ada adalah baseline faktual. Template dan tooling Forsetum kanonik hanya
untuk perilaku yang dihasilkannya; keduanya tidak menetapkan fakta proyek
target.

Tanpa `FULL_ALLOW` yang eksplisit dan dibatasi pada scope tertentu, minta
persetujuan manusia sebelum mengubah berkas target existing. Di dalam scope
tersebut, `FULL_ALLOW` mengizinkan agen memutuskan perubahan rutin yang tidak
destruktif dengan prinsip secure-first dan perubahan minimum. Zona yang secara
teknis dapat ditulis atau berstatus `OPEN` tidak dengan sendirinya memberi
kewenangan. Tindakan destruktif selalu memerlukan persetujuan manusia yang
eksplisit dan khusus untuk tindakan tersebut.

Agen WAJIB berhenti dan meminta konfirmasi manusia apabila:
1. Tindakan berpotensi mengakibatkan kehilangan data permanen atau dampak destruktif.
2. Tindakan memerlukan kredensial rahasia, kunci API berbayar, atau pengeluaran finansial.
3. Terdapat kebutuhan yang bertentangan dengan keputusan yang sudah tercatat di `docs/08-reference/decision-register.md`.
4. Rencana kerja menemui pemblokir tak terduga di mana setiap langkah selanjutnya hanya didasarkan pada spekulasi/asumsi.

## 4. Standar Verifikasi dan Kualitas

- Seluruh hasil deliverable (kode, konfigurasi, naskah copywriting, skrip, laporan) wajib diverifikasi menggunakan perintah lokal sebelum melaporkan penyelesaian.
- Jika terdapat test suite atau alat validator, jalankan:
  ```bash
  ./scripts/validate-harness.sh
  ```
  atau perintah pengujian spesifik proyek.
- Jangan pernah mengklaim berhasil tanpa menyertakan bukti keluaran eksekusi terminal.
