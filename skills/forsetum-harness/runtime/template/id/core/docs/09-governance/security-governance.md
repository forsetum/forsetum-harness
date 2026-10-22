# Tata Kelola Keamanan

Kebijakan ini berlaku untuk setiap proyek dan modul aktif. Kebijakan membantu pengambilan keputusan dan verifikasi keamanan; kebijakan ini tidak menjamin sistem aman.

## Baseline Keamanan

Saat penemuan kebutuhan, identifikasi:

- Aset yang dilindungi, klasifikasi data, data pribadi atau bisnis sensitif, serta lokasi penyimpanan dan pemrosesan rahasia.
- Batas kepercayaan, pengguna dan identitas layanan, hak akses, serta kebutuhan peninjauan akses.
- Masukan dan keluaran tak tepercaya, path berkas, perintah, antarmuka, risiko penyalahgunaan, dan penghabisan sumber daya.
- Layanan eksternal, dependensi, pemasok, plugin, dan paparan rantai pasok lainnya.
- Privasi, persetujuan, retensi, penghapusan, dan persyaratan logging aman.
- Integritas, ketersediaan, backup/pemulihan, keselamatan fisik, dan respons insiden bila relevan.

Terapkan hak minimum, minimisasi data, default aman, dan perlindungan rahasia. Jangan menyalin kredensial, kunci privat, atau data sensitif ke berkas governance, source, artefak hasil generate, atau log.

## Pertimbangan Keamanan Khusus Modul

Nilai setiap concern untuk modul yang dipilih. Sesuaikan kontrol dengan fakta proyek target dan catat alasan bila suatu concern tidak berlaku.

<!-- MODULE_SECURITY_START -->
*Belum ada metadata keamanan modul.*
<!-- MODULE_SECURITY_END -->

## Readiness dan Tinjauan Keamanan

1. Sebelum `READY_FOR_PLAN`, nilai baseline dan seluruh concern modul terpilih. Catat aset, risiko yang relevan, batas kepercayaan, dan alasan ketidakberlakuan.
2. Sebelum `READY_FOR_IMPLEMENTATION`, petakan setiap risiko yang berlaku ke penanggung jawab, kontrol, dan metode verifikasi. Scope tetap `NOT_READY` selama risiko material belum dinilai atau belum ditangani.
3. Catat risiko residual yang diterima dan keputusan manusia pada `docs/08-reference/decision-register.md`. Tinjau ulang kontrol saat scope, data, akses, dependensi, atau konteks operasi berubah.
4. Verifikasi kontrol terhadap perilaku aktual proyek target dan simpan bukti pada dokumentasi terkait. Eskalasi dugaan insiden melalui proses respons yang disetujui proyek.
