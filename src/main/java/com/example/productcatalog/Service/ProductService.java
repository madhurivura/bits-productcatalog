package com.example.productcatalog.Service;

import com.example.productcatalog.Dto.ProductDto;
import com.example.productcatalog.Entity.Product;
import com.example.productcatalog.Repositories.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.context.config.ConfigDataResourceNotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    @Autowired
    ProductRepository productRepository;

    public Product createProduct(ProductDto productDto) {
        try{
            Product product = new Product();
            product.setName(productDto.getName());
            product.setPrice(productDto.getPrice());
            product.setCategory(productDto.getCategory());
            productRepository.save(product);
            return product;
        } catch (RuntimeException e) {
            throw new RuntimeException(e);
        }

    }

    public List<Product> getProducts() {
        return productRepository.findAll();
    }

    public String updateProduct(Long id, ProductDto productDto) {
                try{
                    Product prod = productRepository.findById(id).get();
                    prod.setName(productDto.getName());
                    prod.setPrice(productDto.getPrice());
                    prod.setCategory(productDto.getCategory());

                    productRepository.save(prod);
                    return "product has been updated";
            } catch (RuntimeException e) {
                    throw new RuntimeException(e);
                }
    }

    public String deleteProduct(Long id) {
        if (productRepository.existsById(id)){
            productRepository.deleteById(id);
           return "product has been deleted";
        }else{
            return "couldn't find the product with id " + id;
        }
    }

    public Product getProductById(Long id) {
        return productRepository.findById(id).orElse(null);
    }

    public List<Product> getProductsWithCategory() {
        return productRepository.getProductsWithCategory();
    }
}
