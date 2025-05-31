    package com.example.productcatalog.Controller;


    import com.example.productcatalog.Dto.ProductDto;
    import com.example.productcatalog.Entity.Product;
    import com.example.productcatalog.Repositories.ProductRepository;
    import com.example.productcatalog.Service.ProductService;
    import org.springframework.beans.factory.annotation.Autowired;
    import org.springframework.http.HttpStatus;
    import org.springframework.http.ResponseEntity;
    import org.springframework.web.bind.annotation.*;

    import java.util.HashMap;
    import java.util.List;
    import java.util.Map;
    import java.util.Optional;

    @RestController
    @RequestMapping("/productcatalog/products")
    public class ProductController {

        @Autowired
        public ProductDto productDto;

        @Autowired
        public ProductService productService;

        @PostMapping
        public Product createProduct(@RequestBody ProductDto productDto){
            return productService.createProduct(productDto);
        }

        @GetMapping
        public List<Product> getProducts(){
            return productService.getProducts();
        }
        
        @PutMapping("/{id}")
        public String updateProduct(@PathVariable Long id, @RequestBody ProductDto productDto){
            return productService.updateProduct(id,productDto);
        }

        @DeleteMapping("/{id}")
        public String deleteProduct(@PathVariable Long id){
            return productService.deleteProduct(id);
        }
   }
