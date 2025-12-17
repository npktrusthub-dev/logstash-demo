package com.narola.productservice.web;

import com.narola.productservice.common.utils.Message;
import com.narola.productservice.dto.APIResponse;
import com.narola.productservice.exception.FieldError;
import io.micrometer.tracing.Tracer;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.BindingResult;

import java.util.ArrayList;
import java.util.List;

/**
 * BaseController
 */
@Slf4j
public class BaseController {
    /**
     * prepareSuccessResponse()
     *
     * @param <T>
     * @param data
     * @param tracer
     * @return Returns success response as {@link APIResponse}
     */
    public <T> APIResponse<T> prepareSuccessResponse(T data, Tracer tracer) {
        APIResponse<T> responseVO = new APIResponse<>();
        responseVO.setTraceId(tracer.currentSpan().context().traceId());
        responseVO.setData(data);
        return responseVO;
    }

    /**
     * buildErrorResponse()
     *
     * @param bindingResult
     * @return Returns success response as {@link APIResponse}
     */
    public List<FieldError> buildErrorResponse(BindingResult bindingResult) {
        List<FieldError> errorMessageList = new ArrayList<>();
        for (org.springframework.validation.FieldError error : bindingResult.getFieldErrors()) {
            String errorCode = error.getCode();
            if (errorCode != null) {
                errorMessageList.add(FieldError.builder()
                        .error(Message.get(errorCode)).field(error.getField())
                        .build());
            }
        }
        return errorMessageList;
    }
}
