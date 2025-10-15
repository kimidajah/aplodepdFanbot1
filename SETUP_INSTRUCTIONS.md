# Instruksi Setup Aplikasi Kotlin Hello World

## Langkah 1: Download Gradle Wrapper JAR

Karena ada masalah dengan PowerShell, Anda perlu mengunduh file `gradle-wrapper.jar` secara manual:

1. Buka browser dan kunjungi: https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar
2. Simpan file tersebut ke folder: `gradle/wrapper/gradle-wrapper.jar`

Atau gunakan perintah ini di Command Prompt (bukan PowerShell):
```cmd
curl -L -o gradle/wrapper/gradle-wrapper.jar https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar
```

## Langkah 2: Verifikasi Java Installation

Pastikan Java 17+ terinstall:
```cmd
java -version
```

## Langkah 3: Menjalankan Aplikasi

Setelah file gradle-wrapper.jar terdownload, jalankan aplikasi:

```cmd
gradlew.bat bootRun
```

## Langkah 4: Akses Aplikasi

Buka browser dan kunjungi:
- http://localhost:8080/ - Halaman utama
- http://localhost:8080/hello?name=Kotlin - Hello dengan nama
- http://localhost:8080/api/hello - API response JSON

## Troubleshooting

Jika mengalami error:
1. Pastikan Java 17+ terinstall
2. Pastikan file gradle-wrapper.jar ada di folder gradle/wrapper/
3. Pastikan port 8080 tidak digunakan aplikasi lain
4. Coba restart Command Prompt/PowerShell

## Alternatif: Menggunakan IDE

Anda juga bisa membuka project ini di IntelliJ IDEA:
1. Buka IntelliJ IDEA
2. Pilih "Open" dan pilih folder project ini
3. Tunggu Gradle sync selesai
4. Jalankan class `HelloWorldApplication` 