package com.narola.productservice.repo;

import com.narola.productservice.model.ProductTag;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductTagRepo extends JpaRepository<ProductTag, String> {

}
