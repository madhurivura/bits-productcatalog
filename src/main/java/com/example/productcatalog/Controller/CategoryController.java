package com.example.productcatalog.Controller;

import com.example.productcatalog.Dto.CategoryDto;
import com.example.productcatalog.Dto.ProductDto;
import com.example.productcatalog.Repositories.CategoryRepository;
import com.example.productcatalog.Entity.Category;
import com.example.productcatalog.Service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import lombok.extern.slf4j.Slf4j;

import java.util.HashMap;
import java.util.List;
import java.util.Map;


@Slf4j
@RestController
@RequestMapping("/productcatalog/category")
public class CategoryController {

    @Autowired
    public CategoryService categoryService;

    @Autowired
    public CategoryDto categoryDto;

    @PostMapping
    public String createCategory(@RequestBody CategoryDto categoryDto ){
        return categoryService.createCategory(categoryDto);
    }

    @GetMapping
    public List<Category> getCategories(){
        return categoryService.getCategories();
    }

    @PutMapping("/{id}")
    public String updateCategory(@PathVariable Long id, @RequestBody CategoryDto categoryDto){
        return categoryService.updateCategory(id,categoryDto.getName());
    }

    @DeleteMapping("/{id}")
    public String deleteCategory(@PathVariable Long id){
        return categoryService.deleteCategory(id);
    }
}
