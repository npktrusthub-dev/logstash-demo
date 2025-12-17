package com.narola.productservice.repo;

import com.narola.productservice.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AttributeRepo extends JpaRepository<Product, String> {

}
