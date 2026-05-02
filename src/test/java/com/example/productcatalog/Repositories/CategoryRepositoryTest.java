package com.example.productcatalog.Repositories;

import com.example.productcatalog.Entity.Category;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class CategoryRepositoryTest {

    @Autowired
    private CategoryRepository categoryRepository;

    private Category category;

    @BeforeEach
    void setUp() {
        category = new Category();
        category.setName("Electronics");
        category.setIs_active(true);
    }

    @Test
    void testSaveCategory() {
        Category savedCategory = categoryRepository.save(category);
        assertNotNull(savedCategory);
        assertNotNull(savedCategory.getId());
        assertEquals("Electronics", savedCategory.getName());
    }

    @Test
    void testFindCategoryById() {
        Category savedCategory = categoryRepository.save(category);
        Category foundCategory = categoryRepository.findById(savedCategory.getId()).orElse(null);
        assertNotNull(foundCategory);
        assertEquals("Electronics", foundCategory.getName());
    }

    @Test
    void testUpdateCategory() {
        Category savedCategory = categoryRepository.save(category);
        savedCategory.setName("Clothing");
        Category updatedCategory = categoryRepository.save(savedCategory);
        assertEquals("Clothing", updatedCategory.getName());
    }

    @Test
    void testDeleteCategory() {
        Category savedCategory = categoryRepository.save(category);
        Long categoryId = savedCategory.getId();
        categoryRepository.deleteById(categoryId);
        assertFalse(categoryRepository.existsById(categoryId));
    }

    @Test
    void testGetAllCategories() {
        categoryRepository.save(category);
        Category category2 = new Category();
        category2.setName("Clothing");
        category2.setIs_active(true);
        categoryRepository.save(category2);

        long count = categoryRepository.count();
        assertTrue(count >= 2);
    }

    @Test
    void testCategoryExistsById() {
        Category savedCategory = categoryRepository.save(category);
        assertTrue(categoryRepository.existsById(savedCategory.getId()));
    }

    @Test
    void testCategoryNotFound() {
        assertFalse(categoryRepository.findById(9999L).isPresent());
    }
}