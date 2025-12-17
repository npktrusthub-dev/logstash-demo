package com.narola.productservice.common.enums;

public enum EventType {

    STORE_CREATED("store.created");

    private String value;

    EventType(String value){
        this.value = value;
    }

    public String getValue(){
        return value;
    }
}
