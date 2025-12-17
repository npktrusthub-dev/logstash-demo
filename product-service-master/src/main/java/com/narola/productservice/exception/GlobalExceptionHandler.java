package com.narola.productservice.exception;

import com.narola.productservice.common.utils.Message;
import com.narola.productservice.dto.APIErrorResponse;
import io.micrometer.tracing.Tracer;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

import static com.narola.productservice.common.constants.MessageKeys.GENERAL_ERROR;

@RestControllerAdvice
@Slf4j
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    private Tracer tracer;

    public GlobalExceptionHandler(Tracer tracer) {
        this.tracer = tracer;
    }

    @ExceptionHandler(value = {Exception.class})
    public ResponseEntity<APIErrorResponse> handleException(Exception ex) {
        log.error("GenericExceptionHandler:", ex);
        return ResponseEntity.internalServerError().body(
                APIErrorResponse.builder()
                        .errorMessage(Message
                                .getErrorMessage(GENERAL_ERROR,
                                        new Object[]{tracer.currentSpan().context().traceId()}))
                        .traceId(tracer.currentSpan().context().traceId())
                        .build());
    }

    @ExceptionHandler(value = {ApplicationException.class})
    public ResponseEntity<APIErrorResponse> handleApplicationException(ApplicationException ex) {
        log.warn("ApplicationExceptionHandler:", ex);
        APIErrorResponse responseVO;
        String traceId = tracer.currentSpan().context().traceId();
        if (ex.getErrorMessages() != null) {
            responseVO = APIErrorResponse.builder().traceId(traceId)
                    .errorMessage(ex.getMessage()).fieldError(ex.getErrorMessages()).build();
        } else {
            responseVO = APIErrorResponse.builder().traceId(traceId).errorMessage(ex.getMessage()).build();
        }
        return ResponseEntity.badRequest().body(responseVO);
    }

    @ExceptionHandler(value = {ResourceNotFoundException.class})
    public ResponseEntity<APIErrorResponse> handleResourceNotFoundException(ResourceNotFoundException ex) {
        log.warn("ResourceNotFoundExceptionHandler:", ex);
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(APIErrorResponse.builder()
                        .traceId(tracer.currentSpan().context().traceId())
                        .errorMessage(ex.getMessage())
                        .build());
    }


}
