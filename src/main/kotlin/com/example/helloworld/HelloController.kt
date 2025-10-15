package com.example.helloworld

import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.RequestParam
import org.springframework.web.bind.annotation.RestController

@RestController
class HelloController {

    @GetMapping("/")
    fun hello(): String {
        return "Hello World! Selamat datang di aplikasi Kotlin Spring Boot!"
    }

    @GetMapping("/hello")
    fun helloWithName(@RequestParam(value = "name", defaultValue = "World") name: String): String {
        return "Hello $name! Selamat datang di aplikasi Kotlin Spring Boot!"
    }

    @GetMapping("/api/hello")
    fun helloApi(): Map<String, Any> {
        return mapOf(
            "message" to "Hello World!",
            "language" to "Kotlin",
            "framework" to "Spring Boot",
            "status" to "success"
        )
    }
} 