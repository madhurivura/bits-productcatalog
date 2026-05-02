package com.example.productcatalog.Service;

import com.example.productcatalog.Dto.CategoryDto;
import com.example.productcatalog.Entity.Category;
import com.example.productcatalog.Repositories.CategoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CategoryService {

    @Autowired
    public CategoryDto categoryDto;

    @Autowired
    public CategoryRepository categoryRepository;

    public String createCategory(CategoryDto categoryDto) {
        Category category = new Category();
        category.setName(categoryDto.getName());
        categoryRepository.save(category);
        return categoryDto.getName() + "category created successfully";
    }

    public List<Category> getCategories() {
        return categoryRepository.findAll();
    }

    public String updateCategory(Long id, String name) {
        if (categoryRepository.existsById(id)){
            Category category = categoryRepository.findById(id).get();
            category.setName(name);
            categoryRepository.save(category);
            return "category updated to "+ name + " successfully";
        }
        else{
            return "couldn't find category with id " + id;
        }
    }

    public String deleteCategory(Long id) {
        if (categoryRepository.existsById(id)){
            categoryRepository.deleteById(id);
            return "category with " +id + " category has been deleted";
        }
        else{
            return "category with id " + id + "is not found";
        }
    }

    public Category getCategoryById(Long id) {
        return categoryRepository.findById(id).orElse(null);
    }
}
