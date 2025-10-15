# Panduan Lengkap Setup Aplikasi Kotlin Hello World

## Prerequisites yang Diperlukan

### 1. Install Java 17 atau Lebih Tinggi

**Opsi A: Download dari Oracle**
1. Kunjungi: https://www.oracle.com/java/technologies/downloads/
2. Download Java 17 (Windows x64 Installer)
3. Install dengan default settings
4. Set JAVA_HOME environment variable

**Opsi B: Download dari OpenJDK (Gratis)**
1. Kunjungi: https://adoptium.net/
2. Download Eclipse Temurin JDK 17 (Windows x64)
3. Install dengan default settings

**Set Environment Variable JAVA_HOME:**
1. Buka "System Properties" (Win + R, ketik `sysdm.cpl`)
2. Klik "Environment Variables"
3. Di "System Variables", klik "New"
4. Variable name: `JAVA_HOME`
5. Variable value: `C:\Program Files\Java\jdk-17` (sesuaikan dengan path instalasi)
6. Edit variable `Path`, tambahkan `%JAVA_HOME%\bin`

**Verifikasi Java Installation:**
```cmd
java -version
javac -version
echo %JAVA_HOME%
```

### 2. Download Gradle Wrapper JAR

Karena ada masalah dengan PowerShell, download manual:

1. Buka browser dan kunjungi: https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar
2. Simpan file tersebut ke folder: `gradle/wrapper/gradle-wrapper.jar`

Atau gunakan Command Prompt (bukan PowerShell):
```cmd
curl -L -o gradle/wrapper/gradle-wrapper.jar https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar
```

## Menjalankan Aplikasi

### Langkah 1: Verifikasi Setup
```cmd
java -version
gradlew.bat --version
```

### Langkah 2: Build dan Run
```cmd
# Build project
gradlew.bat build

# Run aplikasi
gradlew.bat bootRun
```

### Langkah 3: Akses Aplikasi
Buka browser dan kunjungi:
- **Homepage**: http://localhost:8080/
- **Hello dengan nama**: http://localhost:8080/hello?name=Kotlin
- **API Hello**: http://localhost:8080/api/hello

## Struktur Project yang Telah Dibuat

```
12. aplodePDFandBot/
├── build.gradle.kts                    # Konfigurasi Gradle dengan Kotlin DSL
├── settings.gradle.kts                 # Nama project
├── gradlew.bat                         # Gradle wrapper untuk Windows
├── gradle/wrapper/
│   ├── gradle-wrapper.properties       # Versi Gradle
│   └── gradle-wrapper.jar              # (perlu di-download manual)
├── src/
│   ├── main/
│   │   ├── kotlin/com/example/helloworld/
│   │   │   ├── HelloWorldApplication.kt    # Main application
│   │   │   └── HelloController.kt          # REST controller
│   │   └── resources/
│   │       └── application.properties      # Konfigurasi aplikasi
│   └── test/
│       └── kotlin/com/example/helloworld/
│           ├── HelloWorldApplicationTests.kt
│           └── HelloControllerTest.kt
├── README.md                           # Dokumentasi lengkap
├── SETUP_INSTRUCTIONS.md               # Instruksi setup
├── COMPLETE_SETUP_GUIDE.md             # Panduan lengkap ini
└── .gitignore                          # File yang di-ignore Git
```

## Fitur Aplikasi

### 1. REST Endpoints
- **GET /** - Menampilkan pesan "Hello World" sederhana
- **GET /hello?name=YourName** - Menampilkan pesan dengan nama kustom
- **GET /api/hello** - Menampilkan response JSON dengan informasi aplikasi

### 2. Response Examples

**GET /**
```
Hello World! Selamat datang di aplikasi Kotlin Spring Boot!
```

**GET /hello?name=Kotlin**
```
Hello Kotlin! Selamat datang di aplikasi Kotlin Spring Boot!
```

**GET /api/hello**
```json
{
    "message": "Hello World!",
    "language": "Kotlin",
    "framework": "Spring Boot",
    "status": "success"
}
```

## Testing

```cmd
# Menjalankan semua test
gradlew.bat test

# Menjalankan test dengan coverage
gradlew.bat test jacocoTestReport
```

## Troubleshooting

### Error: "JAVA_HOME is not set"
- Pastikan Java terinstall
- Set environment variable JAVA_HOME
- Restart Command Prompt/PowerShell

### Error: "gradle-wrapper.jar not found"
- Download file gradle-wrapper.jar manual
- Pastikan file ada di folder gradle/wrapper/

### Error: "Port 8080 already in use"
- Cek aplikasi yang menggunakan port 8080
- Matikan aplikasi tersebut atau ubah port di application.properties

### Error: "Build failed"
- Pastikan semua dependencies terdownload
- Jalankan `gradlew.bat clean build`

## Menggunakan IDE

### IntelliJ IDEA (Recommended)
1. Download IntelliJ IDEA Community Edition (gratis)
2. Buka project folder ini
3. Tunggu Gradle sync selesai
4. Jalankan class `HelloWorldApplication`

### Eclipse
1. Install Eclipse IDE for Java Developers
2. Install Kotlin plugin
3. Import project sebagai Gradle project
4. Jalankan aplikasi

## Selanjutnya

Setelah aplikasi berjalan dengan baik, Anda dapat:

1. **Menambahkan Database**
   - H2 (in-memory database)
   - PostgreSQL atau MySQL

2. **Menambahkan Authentication**
   - Spring Security
   - JWT tokens

3. **Menambahkan Documentation**
   - Swagger/OpenAPI
   - API documentation

4. **Deployment**
   - Docker containerization
   - Cloud deployment (AWS, Azure, GCP)

5. **Monitoring**
   - Actuator endpoints
   - Logging configuration
   - Health checks 