package com.narola.productservice.repo;

import com.narola.productservice.model.ProductPhoto;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductPhotoRepo extends JpaRepository<ProductPhoto, String> {

}
