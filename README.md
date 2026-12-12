# template-build

Pipeline publik untuk build app iOS jadi file `.ipa` **tanpa Mac**, pakai GitHub Actions.

## Isi

```
ios/
  project.yml                 # XcodeGen: definisi project Xcode
  AppTemplate/
    AppTemplateApp.swift      # entry point
    ContentView.swift         # satu layar contoh
.github/workflows/ios.yml     # workflow build unsigned IPA
```

App contohnya sengaja kecil: satu layar, satu tombol. Yang penting pipelinenya, bukan appnya.

## Pakai untuk app kamu

1. Fork repo ini.
2. Ganti folder `ios/AppTemplate/` dengan source app kamu.
3. Sesuaikan `ios/project.yml` (nama target, bundle id, deployment target).
4. Tab **Actions** → **iOS Build (unsigned IPA)** → **Run workflow**.
5. Unduh artifact `AppTemplate-unsigned-ipa` setelah run hijau.

## Hasilnya apa

`.ipa` **unsigned**. Artinya:
- Bisa dipasang lewat sideload (AltStore/SideStore) dengan Apple ID gratis.
- Sertifikat gratis mati dalam 7 hari; harus di-sign ulang.
- **Bukan** untuk App Store. Itu butuh akun Apple Developer berbayar ($99/tahun) dan signing resmi.

## Catatan biaya waktu

Runner macOS di GitHub Actions memakai jatah menit yang dihitung dengan pengali untuk repo privat. Untuk repo publik, runner standar gratis. Mesin macOS dari akun GitHub free tetap punya batas bulanan.
