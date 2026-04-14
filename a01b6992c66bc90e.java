package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class a01b6992c66bc90e {

    @GetMapping("/hello")
    public String hello() {
        return "Hello, World!";
    }
}
