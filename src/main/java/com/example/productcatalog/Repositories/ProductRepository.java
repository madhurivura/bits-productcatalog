package com.example.productcatalog.Repositories;

import com.example.productcatalog.Entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ProductRepository extends JpaRepository<Product, Long> {

    @Query("SELECT p FROM Product p INNER JOIN FETCH p.category c")
    List<Product> getProductsWithCategory();
}