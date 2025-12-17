package com.narola.productservice.common.constants;

import lombok.experimental.UtilityClass;

@UtilityClass
public class KeycloakConstants {
    public static final String BASE_URL = "admin/realms/EvgenyEcommerce/";
    public static final String USER_INFO_URL = "realms/EvgenyEcommerce/protocol/openid-connect/userinfo";
    public static final String TOKEN_ENDPOINT = "realms/EvgenyEcommerce/protocol/openid-connect/token";
    public static final String USERS_URL = "users/";

    public static final String AUTH_HEADER = "Authorization";
    public static final String AUTH_BEARER = "Bearer ";
    public static final String TOKEN_FIELD = "access_token";


}
