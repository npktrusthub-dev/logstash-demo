package com.narola.productservice.repo;

import com.narola.productservice.model.Category;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CategoryRepo extends JpaRepository<Category, String> {

    List<Category> findByName(String name);

    Boolean existsByNameIgnoreCase(String name);

    Boolean existsByCategoryId(String categoryId);

}
