package com.narola.productservice.common.enums;

public enum ProductStatus {

    ACTIVE("Active"),
    DRAFT("Draft"),
    OUT_OF_STOCK("Out of stock"),
    INACTIVE("Inactive");

    private final String value;

    ProductStatus(String s) {
        this.value = s;
    }

    public String getValue() {
        return value;
    }
}
