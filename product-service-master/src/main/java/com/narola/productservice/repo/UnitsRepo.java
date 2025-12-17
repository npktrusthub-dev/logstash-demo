package com.narola.productservice.repo;

import com.narola.productservice.model.Units;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UnitsRepo extends JpaRepository<Units, String> {

}
