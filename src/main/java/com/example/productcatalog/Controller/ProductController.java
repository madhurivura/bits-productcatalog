package com.example.productcatalog.Controller;

import com.example.productcatalog.Dto.ProductDto;
import com.example.productcatalog.Entity.Product;
import com.example.productcatalog.Service.ProductService;
import com.example.productcatalog.Service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/product")
public class ProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("productDto", new ProductDto());
        model.addAttribute("categories", categoryService.getCategories());
        return "product-add";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute ProductDto productDto) {
        productService.createProduct(productDto);
        return "redirect:/product/getall";
    }

    @GetMapping("/getall")
    public String getAll(Model model) {
        model.addAttribute("products", productService.getProductsWithCategory());
        return "product-getall";
    }

    @GetMapping("/getbyid/{id}")
    public String getById(@PathVariable Long id, Model model) {
        Product product = productService.getProductById(id);
        model.addAttribute("product", product);
        return "product-getbyid";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        Product product = productService.getProductById(id);
        ProductDto dto = new ProductDto();
        dto.setName(product.getName());
        dto.setPrice(product.getPrice());
        dto.setCategory(product.getCategory());
        model.addAttribute("productDto", dto);
        model.addAttribute("productId", id);
        model.addAttribute("categories", categoryService.getCategories());
        return "product-edit";
    }

    @PostMapping("/update/{id}")
    public String update(@PathVariable Long id, @ModelAttribute ProductDto productDto) {
        productService.updateProduct(id, productDto);
        return "redirect:/product/getall";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        productService.deleteProduct(id);
        return "redirect:/product/getall";
    }
}