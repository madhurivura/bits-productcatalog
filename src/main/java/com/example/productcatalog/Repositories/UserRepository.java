package com.example.productcatalog.Repositories;

import com.example.productcatalog.Entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
}
