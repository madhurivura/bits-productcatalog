package com.example.productcatalog.Repositories;

import com.example.productcatalog.Entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category,Long> {
}
