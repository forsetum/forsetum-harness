# Siklus Hidup Plan

## Pisahkan tahap workflow, readiness, dan otorisasi

Catat tahap workflow saat ini secara terpisah dari readiness dan otorisasi
untuk eksekusi. Readiness (`NOT_READY`, `READY_FOR_PLAN`, atau
`READY_FOR_IMPLEMENTATION`) hanya menyatakan apakah transisi berikutnya
diizinkan. Readiness tidak menyatakan progres atau penyelesaian. Persetujuan
plan dan instruksi eksplisit untuk mengeksekusi adalah dua keputusan manusia
yang terpisah.

Saat plan pertama disusun, pilih satu direktori plan yang stabil untuk
repository ini dan tambahkan ke `docs/INDEX.md`. Simpan setiap plan di sana
sebagai artefak Markdown. Artefak plan menjadi satu-satunya sumber kanonik
status plan tersebut; indeks dan backlog menautkannya serta merangkum status.

## Isi wajib catatan plan

Setiap plan mencatat:

- tujuan, konteks, scope, dan bukti;
- keputusan terkonfirmasi serta asumsi atau hal yang belum diketahui;
- acceptance criteria dan perintah verifikasi;
- pendekatan rollback dan risiko;
- tahap workflow, readiness, persetujuan, dan otorisasi eksekusi sebagai fakta
  yang terpisah;
- progres tugas, checkpoint terakhir, blocker, dan next action.

Perbarui plan dan entri indeks ketika status atau checkpoint berubah. Catat
tanggal, ringkasan perubahan, bukti, serta peran manusia atau agent yang
bertanggung jawab. Jangan membuat pemahaman plan bergantung pada riwayat chat
atau ID agent.

## Lanjutkan plan

Sebelum melanjutkan plan dari sesi atau agent lain:

1. Baca plan dan catatan keputusan serta bukti yang ditautkan.
2. Periksa repository terkini dan output perintah yang relevan.
3. Bandingkan fakta saat ini dengan checkpoint terakhir.
4. Laporkan drift yang memengaruhi tindakan plan dan perbarui bukti terkait
   sebelum melanjutkan.
5. Lanjutkan dari next action yang tercatat lalu perbarui checkpoint.

## Handoff blocker

Jika pekerjaan tidak dapat dilanjutkan dengan aman, laporkan:

```text
Blocker:
Bukti yang diamati:
Pemeriksaan yang sudah dilakukan:
Dampak dan tahap/scope yang tertahan:
Pekerjaan independen yang aman:
Opsi dan trade-off:
Rekomendasi dan alasan:
Keputusan atau informasi yang diperlukan dari manusia:
Kondisi untuk melanjutkan:
```

Bedakan fakta yang diamati dari hipotesis. Jangan mengarang resolusi atau
menandai blocker selesai tanpa bukti. Lanjutkan pekerjaan independen hanya jika
tidak bergantung pada keputusan atau perubahan yang tertahan.
