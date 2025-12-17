package com.narola.productservice.repo;

import com.narola.productservice.model.ProductVariant;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductVariantRepo extends JpaRepository<ProductVariant, String> {

}
