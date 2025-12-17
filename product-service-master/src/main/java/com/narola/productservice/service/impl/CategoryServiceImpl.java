package com.narola.productservice.service.impl;

import com.narola.productservice.common.utils.Message;
import com.narola.productservice.common.utils.SecurityUtils;
import com.narola.productservice.dto.CategoryDTO;
import com.narola.productservice.exception.ApplicationException;
import com.narola.productservice.model.Category;
import com.narola.productservice.repo.CategoryRepo;
import com.narola.productservice.repo.ProductRepo;
import com.narola.productservice.service.interfaces.ICategoryService;
import org.apache.commons.lang3.StringUtils;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Optional;

import static com.narola.productservice.common.constants.MessageKeys.CATEGORY_DELETE_FAIL;

@Service
public class CategoryServiceImpl implements ICategoryService {

    private final CategoryRepo categoryRepo;
    private final ProductRepo productRepo;
    private final ModelMapper modelMapper;

    public CategoryServiceImpl(CategoryRepo categoryRepo,
                               ProductRepo productRepo,
                               ModelMapper modelMapper) {
        this.categoryRepo = categoryRepo;
        this.productRepo = productRepo;
        this.modelMapper = modelMapper;
    }

    @Override
    public CategoryDTO addCategory(CategoryDTO categoryDTO) {
        Category category = modelMapper.map(categoryDTO, Category.class);
        if (StringUtils.isNotBlank(categoryDTO.getParentCategory())) {
            category.setParentCategory(new Category(categoryDTO.getParentCategory()));
        }
        category.setIsActive(true);
        category.setCreatedBy(SecurityUtils.getUserId());
        category.setUpdatedBy(SecurityUtils.getUserId());
        category.setCreatedDate(LocalDateTime.now());
        category.setUpdatedDate(LocalDateTime.now());
        category = categoryRepo.save(category);
        return getCategoryResponseDTO(category);
    }

    @Override
    public Boolean isCategoryPresent(String categoryId) {
        return categoryRepo.existsByCategoryId(categoryId);
    }

    @Override
    public CategoryDTO updateCategory(CategoryDTO categoryDTO) {
        Category category = categoryRepo.findById(categoryDTO.getCategoryId()).get();
        category.setName(categoryDTO.getName());
        if (StringUtils.isNotBlank(categoryDTO.getParentCategory())) {
            category.setParentCategory(new Category(categoryDTO.getParentCategory()));
        }
        category.setUpdatedBy(SecurityUtils.getUserId());
        category.setUpdatedDate(LocalDateTime.now());
        category = categoryRepo.save(category);
        return getCategoryResponseDTO(category);
    }

    @Override
    public void deleteById(String categoryId) {
        if (productRepo.countAllByCategory_CategoryId(categoryId) > 0) {
            throw new ApplicationException(Message.get(CATEGORY_DELETE_FAIL));
        }
        categoryRepo.deleteById(categoryId);
    }

    @Override
    public Boolean existsByName(String name) {
        return categoryRepo.existsByNameIgnoreCase(name);
    }

    @Override
    public Boolean existsByCategoryId(String categoryId) {
        return categoryRepo.existsByCategoryId(categoryId);
    }

    @Override
    public Optional<Category> getById(String categoryId) {
        return categoryRepo.findById(categoryId);
    }

    private CategoryDTO getCategoryResponseDTO(Category category) {
        CategoryDTO categoryResponseDTO = modelMapper.map(category, CategoryDTO.class);
        categoryResponseDTO.setParentCategory(category.getParentCategory().getCategoryId());
        return categoryResponseDTO;
    }
}
