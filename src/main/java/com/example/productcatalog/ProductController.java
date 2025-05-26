    package com.example.productcatalog;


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
        public ProductRepository productRepository;


        @PostMapping("/add")
        public ResponseEntity<Map<String,Object>> createProduct(@RequestBody Map<String,Object> request){
            String name = request.get("name").toString();
            Double price = Double.parseDouble(request.get("price").toString());
            Long categoryId = Long.parseLong(request.get("category_id").toString());

            Product product = new Product();
            Map<String,Object> message = new HashMap<>();

            if (name == null || name.isEmpty() || price<0){
                message.put("Details:","Invalid");
                return ResponseEntity.badRequest().body(message);
            }
            else{
                product.setName(name);
                product.setPrice(price);
                product.setCategory_id(categoryId);
                message.put("message","Product created successfully");

                productRepository.save(product);
                message.put("id",product.getId());
                return ResponseEntity.accepted().body(message);
            }
        }

        @GetMapping
        public ResponseEntity<?> getProducts(@RequestParam(required = false) Long id){
            if (id != null){
                Optional<Product> reqProduct = productRepository.findById(id);
                if(reqProduct.isPresent()){
                    Map<String,String> msg = new HashMap<>();
                    msg.put("product", reqProduct.get().toString());
                    return ResponseEntity.ok(msg);
                }else{
                    Map<String,String> errorMsg = new HashMap<>();
                    errorMsg.put("error", "product not found");
                    return ResponseEntity.status(HttpStatus.NOT_FOUND).body(errorMsg);
                }
            }
            else{
                List<Product> reqProducts = productRepository.findAll();
                return ResponseEntity.ok(reqProducts);
            }
        }

        @PutMapping("/{id}")
        public ResponseEntity<Map<String,String>> updateProduct(@PathVariable Long id, @RequestBody Map<String,String> myReq){
            Map<String, String> msg = new HashMap<>();
            Optional<Product> prod  = productRepository.findById(id);
            if (prod.isEmpty()){
                msg.put("error","product not found with id");
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(msg);
            }
            try{
                Product product = prod.get();
                if (myReq.containsKey("name")){
                    product.setName(myReq.get("name"));
                }
                if (myReq.containsKey("price")){
                    product.setPrice(Double.valueOf(myReq.get("price")));
                }
                if(myReq.containsKey("category_id")){
                    product.setCategory_id(Long.valueOf(myReq.get("category_id")));
                }

                productRepository.save(product);
                msg.put("message","product updated sucessfully");
                return ResponseEntity.ok(msg);
            } catch (Exception e) {
                msg.put("message","product not found" + e.getMessage());
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(msg);
            }
        }

        @DeleteMapping("/{id}")
        public ResponseEntity<Map<String,String>> deleteProduct(@PathVariable Long id,@RequestBody Map<String,Long> myReq){
            Map<String,String> msg = new HashMap<>();
            Optional<Product> prod = productRepository.findById(myReq.get("id"));
            try{
                if(prod.isEmpty()){
                    msg.put("message","product not found");
                    return ResponseEntity.status(HttpStatus.NOT_FOUND).body(msg);
                }
                else{
                    Product product = prod.get();
                    productRepository.deleteById(myReq.get("id"));
                    msg.put("message","product deleted sucessfully");
                    return ResponseEntity.ok(msg);
                }
            } catch (Exception e) {
                msg.put("message","product could not be deleted" + e.getMessage());
                return ResponseEntity.ok().body(msg);
            }
        }
    }
