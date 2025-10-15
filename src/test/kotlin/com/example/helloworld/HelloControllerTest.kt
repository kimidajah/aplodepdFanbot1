package com.example.helloworld

import org.junit.jupiter.api.Test
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureTestMvc
import org.springframework.boot.test.context.SpringBootTest
import org.springframework.test.web.servlet.MockMvc
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.content
import org.springframework.test.web.servlet.result.MockMvcResultMatchers.status

@SpringBootTest
@AutoConfigureTestMvc
class HelloControllerTest {

    @Autowired
    private lateinit var mockMvc: MockMvc

    @Test
    fun `should return hello world message`() {
        mockMvc.perform(get("/"))
            .andExpect(status().isOk)
            .andExpect(content().string("Hello World! Selamat datang di aplikasi Kotlin Spring Boot!"))
    }

    @Test
    fun `should return hello with custom name`() {
        mockMvc.perform(get("/hello").param("name", "Kotlin"))
            .andExpect(status().isOk)
            .andExpect(content().string("Hello Kotlin! Selamat datang di aplikasi Kotlin Spring Boot!"))
    }

    @Test
    fun `should return JSON response`() {
        mockMvc.perform(get("/api/hello"))
            .andExpect(status().isOk)
            .andExpect(content().json("""
                {
                    "message": "Hello World!",
                    "language": "Kotlin",
                    "framework": "Spring Boot",
                    "status": "success"
                }
            """.trimIndent()))
    }
} 