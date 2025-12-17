package com.narola.productservice.exception;

import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
public class ApplicationException extends RuntimeException {

    private List<FieldError> errorMessages;

    public ApplicationException(String message) {
        super(message);
    }

    public ApplicationException(String message, Throwable ex) {
        super(message, ex);
    }

    public ApplicationException(List<FieldError> errorMessages) {
        super("FieldErrors");
        this.errorMessages = errorMessages;
    }
}
