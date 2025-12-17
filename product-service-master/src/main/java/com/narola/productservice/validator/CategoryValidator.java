package com.narola.productservice.validator;

import com.narola.productservice.common.utils.CommonUtils;
import com.narola.productservice.common.utils.Message;
import com.narola.productservice.dto.CategoryDTO;
import com.narola.productservice.exception.ApplicationException;
import com.narola.productservice.model.Category;
import com.narola.productservice.service.interfaces.ICategoryService;
import jakarta.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.http.HttpMethod;
import org.springframework.stereotype.Component;
import org.springframework.validation.Errors;
import org.springframework.validation.Validator;

import java.util.Optional;

import static com.narola.productservice.common.constants.MessageKeys.*;

@Component("CategoryValidator")
public class CategoryValidator implements Validator {

    public static final String CATEGORY_NAME = "name";
    public static final String PARENT_CATEGORY = "parentCategory";
    public static final int CATEGORY_NAME_LENGTH = 100;

    private final ICategoryService categoryService;

    public CategoryValidator(ICategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @Override
    public boolean supports(Class<?> clazz) {
        return CategoryDTO.class.equals(clazz);
    }

    @Override
    public void validate(Object target, Errors errors) {
        CategoryDTO categoryDTO = (CategoryDTO) target;
        HttpServletRequest request = CommonUtils.getRequest();
        String[] segments = request.getRequestURI().split("/");
        categoryDTO.setCategoryId(segments[segments.length - 1]);
        if (request.getMethod().equals(HttpMethod.POST.name()))
            validatePostCategory(categoryDTO, errors);
        else if (request.getMethod().equals(HttpMethod.PUT.name()))
            validatePutCategory(categoryDTO, errors);
    }

    private void validatePostCategory(CategoryDTO categoryDTO, Errors errors) {
        validateMandatoryFieldsForCreateCategory(categoryDTO, errors);
        validateOptionalFields(categoryDTO, errors);
    }

    private void validateMandatoryFields(CategoryDTO categoryDTO, Errors errors) {
        if (StringUtils.isBlank(categoryDTO.getName()))
            errors.rejectValue(CATEGORY_NAME, CATEGORY_NAME_EMPTY);
        else {
            if (categoryDTO.getName().length() > CATEGORY_NAME_LENGTH)
                errors.rejectValue(CATEGORY_NAME, CATEGORY_NAME_GREATER_LENGTH);
        }
    }

    private void validatePutCategory(CategoryDTO categoryDTO, Errors errors) {
        validateMandatoryFieldsForCategoryUpdate(categoryDTO, errors);
        validateOptionalFields(categoryDTO, errors);
    }

    private void validateMandatoryFieldsForCategoryUpdate(CategoryDTO categoryDTO, Errors errors) {
        validateMandatoryFields(categoryDTO, errors);
        if (StringUtils.isNotBlank(categoryDTO.getName())) {
            validateNewNameUniqueness(categoryDTO, errors);
        }
    }

    private void validateOptionalFields(CategoryDTO categoryDTO, Errors errors) {
        if (StringUtils.isNotBlank(categoryDTO.getParentCategory())) {
            if (!categoryService.existsByCategoryId(categoryDTO.getParentCategory())) {
                errors.rejectValue(PARENT_CATEGORY, PARENT_CATEGORY_NOT_FOUND);
            }
        }
    }

    private void validateMandatoryFieldsForCreateCategory(CategoryDTO categoryDTO, Errors errors) {
        validateMandatoryFields(categoryDTO, errors);
        if (StringUtils.isNotBlank(categoryDTO.getName())) {
            validateNameUniqueness(categoryDTO.getName(), errors);
        }
    }

    private void validateNameUniqueness(String categoryName, Errors errors) {
        if (categoryService.existsByName(categoryName)) {
            errors.rejectValue(CATEGORY_NAME, CATEGORY_NAME_UNIQUE);
        }
    }

    private void validateNewNameUniqueness(CategoryDTO categoryDTO, Errors errors) {
        Optional<Category> optionalCategory = categoryService.getById(categoryDTO.getCategoryId());
        if (optionalCategory.isEmpty())
            throw new ApplicationException(Message.get(CATEGORY_NOT_FOUND));
        Category category = optionalCategory.get();
        if (!category.getName().equalsIgnoreCase(categoryDTO.getName()) && categoryService.existsByName(categoryDTO.getName())) {
            errors.rejectValue(CATEGORY_NAME, CATEGORY_NAME_UNIQUE);
        }
    }

}

