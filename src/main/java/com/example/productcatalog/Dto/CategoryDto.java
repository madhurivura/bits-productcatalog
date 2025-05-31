package com.example.productcatalog.Dto;

import org.springframework.stereotype.Component;

@Component
public class CategoryDto {
    String name;


    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
