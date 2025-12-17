package com.narola.productservice.service.interfaces;

import com.narola.productservice.dto.CategoryDTO;
import com.narola.productservice.model.Category;

import java.util.Optional;

public interface ICategoryService {

    CategoryDTO addCategory(CategoryDTO categoryDTO);

    CategoryDTO updateCategory(CategoryDTO categoryDTO);

    Boolean isCategoryPresent(String categoryId);

    Boolean existsByName(String name);

    Boolean existsByCategoryId(String categoryId);

    Optional<Category> getById(String categoryId);

    void deleteById(String categoryId);

}
