package com.narola.productservice.web.impl;

import com.narola.productservice.common.constants.AppConstants;
import com.narola.productservice.dto.APIResponse;
import com.narola.productservice.dto.CategoryDTO;
import com.narola.productservice.exception.ApplicationException;
import com.narola.productservice.service.interfaces.ICategoryService;
import com.narola.productservice.web.BaseController;
import com.narola.productservice.web.interfaces.ICategoryController;
import io.micrometer.tracing.Tracer;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.BindingResult;
import org.springframework.validation.Validator;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;

@RestController
@Slf4j
@RequestMapping(AppConstants.ProductService.CATEGORY_BASE_URL)
public class CategoryController extends BaseController implements ICategoryController {

    private final ICategoryService categoryService;
    private final Tracer tracer;
    private final Validator validator;

    public CategoryController(ICategoryService categoryService,
                              Tracer tracer,
                              @Qualifier("CategoryValidator") Validator validator) {
        this.categoryService = categoryService;
        this.tracer = tracer;
        this.validator = validator;
    }

    @InitBinder("categoryDTO")
    public void initBinder(WebDataBinder binder) {
        binder.setValidator(validator);
    }

    @PostMapping
    public ResponseEntity<APIResponse<CategoryDTO>> createCategory(@Validated @RequestBody CategoryDTO categoryDTO,
                                                                   BindingResult bindingResult) {
        if (log.isDebugEnabled()) {
            log.debug("createCategory request:{}", categoryDTO);
        }
        if (bindingResult.hasErrors()) {
            throw new ApplicationException(buildErrorResponse(bindingResult));
        }
        ResponseEntity<APIResponse<CategoryDTO>> responseEntity = ResponseEntity.ok(prepareSuccessResponse(
                categoryService.addCategory(categoryDTO),
                tracer));
        if (log.isDebugEnabled()) {
            log.debug("createCategory response:{}", responseEntity);
        }
        return responseEntity;
    }

    @PutMapping(AppConstants.ProductService.BY_CATEGORY_ID)
    public ResponseEntity<APIResponse<CategoryDTO>> updateCategory(@PathVariable String categoryId,
                                                                   @RequestBody @Validated CategoryDTO categoryDTO,
                                                                   BindingResult bindingResult) {
        if (log.isDebugEnabled()) {
            log.debug("updateStore request:{}", categoryDTO);
        }
        if (bindingResult.hasErrors()) {
            throw new ApplicationException(buildErrorResponse(bindingResult));
        }
        categoryDTO.setCategoryId(categoryId);
        ResponseEntity<APIResponse<CategoryDTO>> responseEntity = ResponseEntity.
                ok(prepareSuccessResponse(categoryService
                        .updateCategory(categoryDTO), tracer));
        if (log.isDebugEnabled()) {
            log.debug("updateCategory response:{}", responseEntity);
        }
        return responseEntity;
    }

    @DeleteMapping(AppConstants.ProductService.BY_CATEGORY_ID)
    public ResponseEntity<APIResponse<Void>> deleteCategoryById(@PathVariable String categoryId) {
        if (log.isDebugEnabled()) {
            log.debug("deleteCategory request:{}", categoryId);
        }
        categoryService.deleteById(categoryId);
        ResponseEntity<APIResponse<Void>> responseEntity = ResponseEntity.ok(prepareSuccessResponse(null,
                tracer));
        if (log.isDebugEnabled()) {
            log.debug("deleteCategory response:{}", responseEntity);
        }
        return responseEntity;
    }
}
