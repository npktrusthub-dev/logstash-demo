package com.narola.productservice.common.utils;

import jakarta.annotation.PostConstruct;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.MessageSource;
import org.springframework.context.support.MessageSourceAccessor;
import org.springframework.stereotype.Component;

import java.util.Locale;


@Component
public class Message {

    private static final String ERROR_PREFIX = "";

    private static MessageSourceAccessor messageSourceAccessor;

    @Autowired
    private MessageSource messageSource;

    @PostConstruct
    private void setup() {
        messageSourceAccessor = new MessageSourceAccessor(this.messageSource);
    }

    public static String get(String code, Object[] params, String defaultMessage) {
        return messageSourceAccessor.getMessage(code, params, defaultMessage, Locale.ENGLISH);
    }

    public static String getErrorMessage(String errorCode, Object[] params, String defaultMessage) {
        return messageSourceAccessor.getMessage(CommonUtils.concatStrings(ERROR_PREFIX, errorCode), params, defaultMessage, Locale.ENGLISH);
    }

    public static String get(String code) {
        return get(code, null, null);
    }

    public static String get(String code, String defaultMessage) {
        return get(code, null, defaultMessage);
    }

    public static String get(String code, Object[] params) {
        return get(code, params, null);
    }

    public static String getErrorMessage(String code, String defaultMessage) {
        return getErrorMessage(code, null, defaultMessage);
    }

    public static String getErrorMessage(String errorCode) {
        return getErrorMessage(CommonUtils.concatStrings("", errorCode), null, null);
    }

    public static String getErrorMessage(String errorCode, Object[] params) {
        return getErrorMessage(errorCode, params, null);
    }

}
