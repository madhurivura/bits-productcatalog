package com.example.productcatalog.Repositories;

import com.example.productcatalog.Entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductRepository extends JpaRepository<Product, Long> {
}
