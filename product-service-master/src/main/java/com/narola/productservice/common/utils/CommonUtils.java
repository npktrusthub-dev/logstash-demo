package com.narola.productservice.common.utils;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

@Component
public class CommonUtils {

    public static String concatStrings(Object... strings) {
        StringBuilder builder = new StringBuilder("");
        for (Object token : strings) {
            builder.append(token);
        }
        return builder.toString();
    }

    public static HttpServletRequest getRequest() {
        return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes())
                        .getRequest();
    }
}
