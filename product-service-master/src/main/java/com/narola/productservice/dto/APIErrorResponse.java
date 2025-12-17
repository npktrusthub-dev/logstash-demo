package com.narola.productservice.dto;

import com.narola.productservice.exception.FieldError;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class APIErrorResponse {
    private String traceId;
    private String errorMessage;
    private List<FieldError> fieldError;
}
