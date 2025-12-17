package com.narola.productservice.repo;

import com.narola.productservice.model.ProductAttribute;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductAttributeRepo extends JpaRepository<ProductAttribute, String> {

}
