package com.narola.productservice.common.constants;

import lombok.experimental.UtilityClass;

@UtilityClass
public class AppConstants {

    public static final String BASE64_FORMAT = "^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{3}=|[A-Za-z0-9+/]{2}==)?$";

    public static final String KEYCLOAK_ADMIN_USER = "161e253a-0aec-41e7-86b1-7149f9097701";

    public static final String API_PREFIX = "/api";
    public static final String EMAIL_FIELD = "email";
    public static final String NAME_FIELD = "name";

    public static final String MDC_SERVICE_NAME = "serviceName";
    public static final String MDC_USER_ID = "user";
    public static final String MDC_REQUEST_URL = "requestUrl";

    public static class StoreService {

        public static final String STORE_BASE_URL = API_PREFIX + "/stores";
        public static final String PARTIAL_UPDATE_STORE_BY_ID = "/{storeId}";
        public static final String UPDATE_STORE_BY_ID = "/{storeId}";
        public static final String GET_STORE_BY_ID = "/{storeId}";
        public static final String GET_STORE_BY_USERID = "/user/{userId}";
        public static final String GET_CURRENT_USER_STORE = "/me";
        public static final String CHECK_ATTR_UNIQUNESS = "/unique";
        public static final String STORE_COMPLETENESS = "/{storeId}/completeness";
        public static final String STORE_PUBLISH = "/{storeId}/publish";

        public static final String STORE_ADDRESS_BASE_URL = API_PREFIX + "/store/{storeId}/addresses";
        public static final String STORE_ADDRESS_URL_BY_ADDRESS_ID = "/{addressId}";

        public static final String CANCELLATION_POLICY_BASE_URL = API_PREFIX + "/store/{storeId}/cancellation";
        public static final String CANCELLATION_POLICY_URL_BY_ID = "/{policyId}";

        public static final String RETURN_EXCHANGE_POLICY_BASE_URL = API_PREFIX + "/store/{storeId}/policies";
        public static final String RETURN_EXCHANGE_POLICY_URL_BY_ID = "/{policyId}";

        public static final String STORE_PHOTO_BASE_URL = API_PREFIX + "/store/{storeId}/photos";
        public static final String STORE_PHOTO_URL_BY_ID = "/{photoId}";

        public static final String STORE_LINK_BASE_URL = API_PREFIX + "/store/{storeId}/links";
        public static final String STORE_LINK_URL_BY_ID = "/{linkId}";

        public static final String BUSINESS_PROFILE_BASE_URL = API_PREFIX + "/store/{storeId}/business";
        public static final String BUSINESS_PROFILE_URL_BY_ID = "/{businessProfileId}";
        public static final String BUSINESS_PROFILE_URL_REFRESH_URL = "/{businessProfileId}/refresh";
    }

    public static class PaymentService {

        public static final String GET_PAYMENT_ACCOUNT_STATUS_1 = API_PREFIX + "/payment-accounts/"; // add storeId in middle
        public static final String GET_PAYMENT_ACCOUNT_STATUS_2 = "/status";
    }

    public static class ProductService {

        public static final String CATEGORY_BASE_URL = API_PREFIX + "/categories";
        public static final String BY_CATEGORY_ID = "/{categoryId}";

    }

}
