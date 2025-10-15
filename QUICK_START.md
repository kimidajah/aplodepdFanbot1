# 🚀 Quick Start Guide - Kotlin Hello World

## Langkah 1: Install Java 17 (Wajib)

### Opsi A: Download dari Eclipse Temurin (Recommended - Gratis)
1. Buka browser dan kunjungi: **https://adoptium.net/**
2. Klik tombol "Latest LTS Release" (Java 17)
3. Download file `.msi` untuk Windows x64
4. Install dengan default settings
5. Restart Command Prompt/PowerShell

### Opsi B: Download dari Oracle
1. Buka browser dan kunjungi: **https://www.oracle.com/java/technologies/downloads/**
2. Download Java 17 (Windows x64 Installer)
3. Install dengan default settings
4. Restart Command Prompt/PowerShell

### Verifikasi Java Installation
```cmd
java -version
```
Harus menampilkan versi Java 17 atau lebih tinggi.

## Langkah 2: Download Gradle Wrapper JAR

1. Buka browser dan kunjungi: **https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar**
2. Simpan file tersebut ke folder: `gradle/wrapper/gradle-wrapper.jar`

## Langkah 3: Jalankan Aplikasi

### Cara 1: Menggunakan Script Otomatis
```cmd
.\run-app.bat
```

### Cara 2: Manual
```cmd
# Build dan run aplikasi
.\gradlew.bat bootRun

# Tunggu sampai aplikasi berjalan (akan muncul log Spring Boot)
# Kemudian buka browser Edge dan kunjungi: http://localhost:8080/
```

## Langkah 4: Buka di Microsoft Edge

Setelah aplikasi berjalan, buka Microsoft Edge dan kunjungi:

- **🏠 Homepage**: http://localhost:8080/
- **👋 Hello dengan nama**: http://localhost:8080/hello?name=Kotlin
- **📡 API Hello**: http://localhost:8080/api/hello

## 🎯 Hasil yang Diharapkan

### Homepage (http://localhost:8080/)
```
Hello World! Selamat datang di aplikasi Kotlin Spring Boot!
```

### Hello dengan nama (http://localhost:8080/hello?name=Kotlin)
```
Hello Kotlin! Selamat datang di aplikasi Kotlin Spring Boot!
```

### API Hello (http://localhost:8080/api/hello)
```json
{
    "message": "Hello World!",
    "language": "Kotlin",
    "framework": "Spring Boot",
    "status": "success"
}
```

## 🔧 Troubleshooting

### Error: "Java is not installed"
- Pastikan Java 17+ terinstall
- Restart Command Prompt/PowerShell setelah install
- Cek dengan `java -version`

### Error: "gradle-wrapper.jar not found"
- Download file gradle-wrapper.jar manual dari link di atas
- Simpan ke folder `gradle/wrapper/`

### Error: "Port 8080 already in use"
- Cek aplikasi yang menggunakan port 8080
- Matikan aplikasi tersebut atau ubah port di `application.properties`

### Error: "Build failed"
- Pastikan semua dependencies terdownload
- Jalankan `.\gradlew.bat clean build`

## 📱 Screenshot yang Diharapkan

Setelah berhasil, Anda akan melihat:
1. Terminal menampilkan log Spring Boot yang berjalan
2. Browser Edge terbuka otomatis ke http://localhost:8080/
3. Halaman web menampilkan pesan "Hello World! Selamat datang di aplikasi Kotlin Spring Boot!"

## 🎉 Selamat!

Anda telah berhasil menjalankan aplikasi Kotlin Hello World dengan Spring Boot dan membukanya di Microsoft Edge! 