package com.narola.productservice.common.utils;

import lombok.experimental.UtilityClass;
import org.springframework.security.core.context.SecurityContextHolder;

//@Component
@UtilityClass
public class SecurityUtils {

    private static String token;

    public static String getUserId() {
        return (String) SecurityContextHolder.getContext().getAuthentication().getCredentials();
    }

    public static String getToken() {
        return token;
    }

    public static void setToken(String token) {
        SecurityUtils.token = token;
    }
}
