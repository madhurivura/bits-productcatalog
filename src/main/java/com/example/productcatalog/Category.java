package com.example.productcatalog;


import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table
public class Category {


    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)


    private Long id;

    @Column
    private String name;

    @Column
    private boolean is_active;

    @Column
    private LocalDateTime created_at;

    @Column
    private LocalDateTime updated_at;


    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public boolean isIs_active() {
        return is_active;
    }

    public void setIs_active(boolean is_active) {
        this.is_active = is_active;
    }

    public LocalDateTime getCreated_at() {
        return created_at;
    }

    public void setCreated_at(LocalDateTime created_at) {
        this.created_at = created_at;
    }

    public LocalDateTime getUpdated_at() {
        return updated_at;
    }

    public void setUpdated_at(LocalDateTime updated_at) {
        this.updated_at = updated_at;
    }


}
