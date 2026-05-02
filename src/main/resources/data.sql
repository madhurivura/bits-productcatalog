INSERT IGNORE INTO category (name, is_active) VALUES ('Electronics', true);
INSERT IGNORE INTO category (name, is_active) VALUES ('Clothing', true);
INSERT IGNORE INTO category (name, is_active) VALUES ('Books', true);
INSERT IGNORE INTO category (name, is_active) VALUES ('Sports', true);
INSERT IGNORE INTO category (name, is_active) VALUES ('Furniture', true);

INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Phone', 20000, 1, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Laptop', 50000, 1, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Shirt', 1000, 2, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Jeans', 2000, 2, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Book1', 500, 3, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Bat', 1500, 4, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Sofa', 30000, 5, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Table', 7000, 5, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Shoes', 2500, 2, true);
INSERT IGNORE INTO product (name, price, category_id, is_active) VALUES ('Headphones', 3000, 1, true);