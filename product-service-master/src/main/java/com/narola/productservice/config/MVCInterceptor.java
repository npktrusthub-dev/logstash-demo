package com.narola.productservice.config;

import com.narola.productservice.common.utils.SecurityUtils;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.MDC;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import static com.narola.productservice.common.constants.AppConstants.MDC_REQUEST_URL;
import static com.narola.productservice.common.constants.AppConstants.MDC_USER_ID;

@Component
public class MVCInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        MDC.put(MDC_USER_ID, SecurityUtils.getUserId());
        MDC.put(MDC_REQUEST_URL, request.getRequestURL().toString());
        return true;
    }
}
