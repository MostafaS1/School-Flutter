package com.example.demo.controllers;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/products")
@CrossOrigin
public class SearchController {

    @GetMapping("/search")
    public Map<String, Object> search(@RequestParam String barcode) {
        System.out.println("Searching for: " + barcode);

        return Map.of(
                "barcode", barcode,
                "found", false,
                "message", "Searching for barcode " + barcode
        );
    }
}