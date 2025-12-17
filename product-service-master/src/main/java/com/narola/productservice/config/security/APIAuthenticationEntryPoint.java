package com.narola.productservice.config.security;

import com.narola.productservice.common.constants.MessageKeys;
import com.narola.productservice.common.utils.Message;
import com.narola.productservice.common.utils.ObjectUtils;
import com.narola.productservice.dto.APIErrorResponse;
import io.micrometer.tracing.Tracer;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.stereotype.Component;

import java.io.IOException;

@Component
public class APIAuthenticationEntryPoint implements AuthenticationEntryPoint {

    private Tracer tracer;

    public APIAuthenticationEntryPoint(Tracer tracer) {
        this.tracer = tracer;
    }

    @Override
    public void commence(HttpServletRequest request, HttpServletResponse response, AuthenticationException authException) throws IOException {
        APIErrorResponse apiErrorResponse = APIErrorResponse.builder()
                .errorMessage(Message.get(MessageKeys.AUTH_UNAUTHORIZED_ACCESS))
                .traceId(tracer.currentSpan().context().traceId()).build();
        response.setContentType(MediaType.APPLICATION_JSON_VALUE);
        response.setStatus(HttpStatus.UNAUTHORIZED.value());
        response.getWriter().print(ObjectUtils.getDefaultObjectMapper().writeValueAsString(apiErrorResponse));
    }
}
