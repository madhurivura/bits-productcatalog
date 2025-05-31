package com.example.productcatalog.Dto;

import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Component;

@Component
public class ProductDto {
    String name;
    Double price;
    Long category_id;

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public Long getCategory_id() {
        return category_id;
    }

    public void setCategory_id(Long category_id) {
        this.category_id = category_id;
    }
}
