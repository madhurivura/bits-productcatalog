package com.example.productcatalog.Repositories;

import com.example.productcatalog.Entity.Product;
import com.example.productcatalog.Entity.Category;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class ProductRepositoryTest {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    private Product product;
    private Category category;

    @BeforeEach
    void setUp() {
        category = new Category();
        category.setName("Electronics");
        category.setIs_active(true);
        categoryRepository.save(category);

        product = new Product();
        product.setName("Laptop");
        product.setPrice(50000.0);
        product.setCategory(category);
        product.setIs_active(true);
    }

    @Test
    void testSaveProduct() {
        Product savedProduct = productRepository.save(product);
        assertNotNull(savedProduct);
        assertNotNull(savedProduct.getId());
        assertEquals("Laptop", savedProduct.getName());
        assertEquals(50000.0, savedProduct.getPrice());
    }

    @Test
    void testFindProductById() {
        Product savedProduct = productRepository.save(product);
        Product foundProduct = productRepository.findById(savedProduct.getId()).orElse(null);
        assertNotNull(foundProduct);
        assertEquals("Laptop", foundProduct.getName());
    }

    @Test
    void testUpdateProduct() {
        Product savedProduct = productRepository.save(product);
        savedProduct.setName("Desktop");
        savedProduct.setPrice(60000.0);
        Product updatedProduct = productRepository.save(savedProduct);
        assertEquals("Desktop", updatedProduct.getName());
        assertEquals(60000.0, updatedProduct.getPrice());
    }

    @Test
    void testDeleteProduct() {
        Product savedProduct = productRepository.save(product);
        Long productId = savedProduct.getId();
        productRepository.deleteById(productId);
        assertFalse(productRepository.existsById(productId));
    }

    @Test
    void testGetAllProducts() {
        productRepository.save(product);
        Product product2 = new Product();
        product2.setName("Phone");
        product2.setPrice(20000.0);
        product2.setCategory(category);
        product2.setIs_active(true);
        productRepository.save(product2);

        long count = productRepository.count();
        assertTrue(count >= 2);
    }

    @Test
    void testProductWithCategory() {
        Product savedProduct = productRepository.save(product);
        assertNotNull(savedProduct.getCategory());
        assertEquals("Electronics", savedProduct.getCategory().getName());
    }

    @Test
    void testGetProductsWithCategory() {
        productRepository.save(product);
        List<Product> products = productRepository.getProductsWithCategory();
        assertFalse(products.isEmpty());
    }

    @Test
    void testProductExistsById() {
        Product savedProduct = productRepository.save(product);
        assertTrue(productRepository.existsById(savedProduct.getId()));
    }

    @Test
    void testProductNotFound() {
        assertFalse(productRepository.findById(9999L).isPresent());
    }
}