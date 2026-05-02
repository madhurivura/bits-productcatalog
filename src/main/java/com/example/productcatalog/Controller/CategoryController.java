package com.example.productcatalog.Controller;

import com.example.productcatalog.Dto.CategoryDto;
import com.example.productcatalog.Entity.Category;
import com.example.productcatalog.Service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/category")
public class CategoryController {

    @Autowired
    private CategoryService categoryService;

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("categoryDto", new CategoryDto());
        return "category-add";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute CategoryDto categoryDto) {
        categoryService.createCategory(categoryDto);
        return "redirect:/category/getall";
    }

    @GetMapping("/getall")
    public String getAll(Model model) {
        model.addAttribute("categories", categoryService.getCategories());
        return "category_getall";
    }

    @GetMapping("/getbyid/{id}")
    public String getById(@PathVariable Long id, Model model) {
        Category category = categoryService.getCategoryById(id);
        model.addAttribute("category", category);
        return "category-getbyid";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Category category = categoryService.getCategoryById(id);
        model.addAttribute("categoryDto", category);
        model.addAttribute("categoryId", id);
        return "category-edit";
    }

    @PostMapping("/update/{id}")
    public String update(@PathVariable Long id, @ModelAttribute CategoryDto categoryDto) {
        categoryService.updateCategory(id, categoryDto.getName());
        return "redirect:/category/getall";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        categoryService.deleteCategory(id);
        return "redirect:/category/getall";
    }
}