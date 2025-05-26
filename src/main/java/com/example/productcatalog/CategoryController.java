package com.example.productcatalog;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import lombok.extern.slf4j.Slf4j;

import java.util.HashMap;
import java.util.Map;


@Slf4j
@RestController
@RequestMapping("/productcatalog")
public class CategoryController {

    @Autowired
    public CategoryRepository categoryRepository;

    @PostMapping("/categories")
    public ResponseEntity< Map<String,Object>> createCategory(@RequestBody Map<String,String> request){

        String name = request.get("name");
        Map<String,Object> message = new HashMap<>();

        if ((name == null) || (name.isEmpty())){
            message.put("Category: ","Null");
            return ResponseEntity.badRequest().body(message);
        }
        else{
            Category category = new Category();
            category.setName(name);

            message.put("message:","Category created successfully");
            message.put("id:", category.getId());

            categoryRepository.save(category);
            return ResponseEntity.accepted().body(message);
        }

    }

}
