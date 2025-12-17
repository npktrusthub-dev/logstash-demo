package com.narola.productservice.common.enums.converter;

import com.narola.productservice.common.enums.ProductStatus;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class ProductStatusConverter implements AttributeConverter<ProductStatus, String> {

    @Override
    public String convertToDatabaseColumn(ProductStatus attribute) {
        return attribute.getValue();
    }

    @Override
    public ProductStatus convertToEntityAttribute(String dbData) {
        for (ProductStatus businessType : ProductStatus.values()) {
            if (businessType.getValue().equalsIgnoreCase(dbData)) {
                return businessType;
            }
        }
        return null;
    }
}
