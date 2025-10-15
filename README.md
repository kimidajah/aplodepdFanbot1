# Hello World Kotlin Spring Boot Application

Aplikasi "Hello World" sederhana menggunakan Kotlin dan Spring Boot framework.

## Fitur

- ✅ REST API dengan Spring Boot
- ✅ Endpoint untuk menampilkan pesan "Hello World"
- ✅ Endpoint dengan parameter nama
- ✅ Response dalam format JSON
- ✅ Unit testing dengan JUnit 5
- ✅ Konfigurasi Gradle dengan Kotlin DSL

## Endpoint yang Tersedia

1. **GET /** - Menampilkan pesan "Hello World" sederhana
2. **GET /hello?name=YourName** - Menampilkan pesan dengan nama kustom
3. **GET /api/hello** - Menampilkan response JSON dengan informasi aplikasi

## Prerequisites

Sebelum menjalankan aplikasi, pastikan Anda memiliki:

- Java 17 atau lebih tinggi
- Gradle (akan di-download otomatis oleh Gradle Wrapper)

## Cara Menjalankan Aplikasi

### 1. Menggunakan Gradle Wrapper

```bash
# Menjalankan aplikasi
./gradlew bootRun

# Atau pada Windows
gradlew.bat bootRun
```

### 2. Build dan Run JAR

```bash
# Build aplikasi
./gradlew build

# Menjalankan JAR file
java -jar build/libs/hello-world-kotlin-0.0.1-SNAPSHOT.jar
```

### 3. Menggunakan IDE

Buka project di IntelliJ IDEA atau Eclipse dan jalankan class `HelloWorldApplication`.

## Testing

```bash
# Menjalankan semua test
./gradlew test

# Menjalankan test dengan coverage
./gradlew test jacocoTestReport
```

## Akses Aplikasi

Setelah aplikasi berjalan, Anda dapat mengakses:

- **Homepage**: http://localhost:8080/
- **Hello dengan nama**: http://localhost:8080/hello?name=Kotlin
- **API Hello**: http://localhost:8080/api/hello

## Struktur Project

```
src/
├── main/
│   ├── kotlin/
│   │   └── com/example/helloworld/
│   │       ├── HelloWorldApplication.kt    # Main application class
│   │       └── HelloController.kt          # REST controller
│   └── resources/
│       └── application.properties          # Application configuration
└── test/
    └── kotlin/
        └── com/example/helloworld/
            ├── HelloWorldApplicationTests.kt  # Application tests
            └── HelloControllerTest.kt         # Controller tests
```

## Teknologi yang Digunakan

- **Kotlin** - Bahasa pemrograman utama
- **Spring Boot** - Framework untuk aplikasi web
- **Gradle** - Build tool dengan Kotlin DSL
- **JUnit 5** - Framework testing
- **Jackson** - JSON processing

## Contoh Response

### GET /
```
Hello World! Selamat datang di aplikasi Kotlin Spring Boot!
```

### GET /hello?name=Kotlin
```
Hello Kotlin! Selamat datang di aplikasi Kotlin Spring Boot!
```

### GET /api/hello
```json
{
    "message": "Hello World!",
    "language": "Kotlin",
    "framework": "Spring Boot",
    "status": "success"
}
```

## Troubleshooting

Jika mengalami masalah:

1. Pastikan Java 17+ terinstall: `java -version`
2. Pastikan port 8080 tidak digunakan aplikasi lain
3. Cek log aplikasi untuk error details
4. Jalankan `./gradlew clean build` untuk rebuild project

## Selanjutnya

Untuk pengembangan lebih lanjut, Anda dapat:

- Menambahkan database (H2, PostgreSQL, MySQL)
- Implementasi authentication dan authorization
- Menambahkan Swagger/OpenAPI documentation
- Implementasi logging yang lebih advanced
- Menambahkan Docker support 