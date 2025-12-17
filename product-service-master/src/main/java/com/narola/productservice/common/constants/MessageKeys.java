package com.narola.productservice.common.constants;

import lombok.experimental.UtilityClass;

@UtilityClass
public class MessageKeys {
    public static final String GENERAL_ERROR = "general.error";
    public static final String AUTH_UNAUTHORIZED_ACCESS = "auth.unauthorized.access";

    public static final String VALIDATION_ERRORS = "validation.errors";
    public static final String AUTH_EXCEPTION_MESSAGE = "auth.exception.Message";
    public static final String AUTH_TOKEN_NOT_FOUND = "auth.token.notfound";
    public static final String AUTH_TOKEN_EXCEPTION_HEADER = "JWT_TOKEN_EXCEPTION_MESSAGE";
    public static final String GENERAL_EXCEPTION_MESSAGE = "general.exception.Message";
    public static final String STORE_NOT_FOUND = "store.notfound";
    public static final String STORE_STATUS_EMPTY = "store.status.empty";
    public static final String STORE_USERID_EMPTY = "store.userid.empty";
    public static final String STORE_NAME_EMPTY = "store.name.empty";
    public static final String STORE_NAME_GREATER_LENGTH = "store.name.greater.length";
    public static final String STORE_EMAIL_EMPTY = "store.email.empty";
    public static final String STORE_EMAIL_GREATER_LENGTH = "store.email.greater.length";
    public static final String STORE_TITLE_EMPTY = "store.title.empty";
    public static final String STORE_TITLE_GREATER_LENGTH = "store.title.greater.length";
    public static final String STORE_ICON_PATH_EMPTY = "store.iconPath.empty";
    public static final String STORE_BANNER_PATH_EMPTY = "store.bannerPath.empty";
    public static final String STORE_STORY_TITLE_GREATER_LENGTH = "store.story.title.greater.length";
    public static final String STORE_STORY_DESCRIPTION_EMPTY = "store.story.description.empty";
    public static final String STORE_ANNOUNCEMENT_TITLE_GREATER_LENGTH = "store.announcement.title.greater.length";
    public static final String STORE_ANNOUNCEMENT_DESCRIPTION_EMPTY = "store.announcement.description.empty";
    public static final String STORE_MESSAGE_TO_BUYER_GREATER_LENGTH = "store.buyer.message.greater.length";
    public static final String STORE_ORDER_CUSTOMIZATION_EMPTY = "store.order.customization.empty";
    public static final String STORE_VACATION_MODE_EMPTY = "store.vacation.mode.empty";
    public static final String STORE_VACATION_AUTO_REPLY_GREATER_LENGTH = "store.vacation.autoreply.greater.length";
    public static final String STORE_WORKING_HOURS_FROM_EMPTY = "store.workinghours.from.empty";
    public static final String STORE_WORKING_HOURS_TO_EMPTY = "store.workinghours.to.empty";
    public static final String STORE_OFF_WORK_MESSAGE_EMPTY = "store.offwork.message.empty";
    public static final String STORE_POLICY_DOC_PATH_EMPTY = "store.policydoc.path.empty";

    public static final String STORE_STATUS_INVALID = "store.status.invalid";
    public static final String STORE_ADDRESS_NOT_FOUND = "store.address.notfound";

    public static final String CITY_NOT_FOUND = "city.notfound";
    public static final String STATE_NOT_FOUND = "state.notfound";
    public static final String COUNTRY_NOT_FOUND = "country.notfound";

    public static final String CANCELLATION_POLICY_NOT_FOUND = "cancellation.policy.notfound";
    public static final String CANCELLATION_POLICY_CANCELLATION_EMPTY = "cancellation.policy.cancelled.empty";
    public static final String CANCELLATION_POLICY_STORE_EMPTY = "cancellation.policy.store.empty";
    public static final String CANCELLATION_POLICY_EXIST = "cancellation.policy.exist";
    public static final String CANCELLATION_POLICY_CANCELLATION_DEADLINE_EMPTY = "cancellation.policy.cancellation.deadline.empty";

    public static final String RETURN_EXCHANGE_POLICY_NOT_FOUND = "return.exchange.policy.notfound";
    public static final String RETURN_EXCHANGE_POLICY_STORE_EMPTY = "return.exchange.policy.store.empty";
    public static final String RETURN_EXCHANGE_POLICY_EXCHANGE_EMPTY = "return.exchange.policy.exchange.empty";
    public static final String RETURN_EXCHANGE_POLICY_RETURN_EMPTY = "return.exchange.policy.return.empty";
    public static final String RETURN_EXCHANGE_POLICY_RETURN_PERIOD_EMPTY = "return.exchange.policy.return.period.empty";
    public static final String RETURN_EXCHANGE_POLICY_EXIST = "return.exchange.policy.exist";
    public static final String RETURN_EXCHANGE_POLICY_DELETED = "return.exchange.policy.deleted";

    public static final String NO_STORE_ATTRIBUTE_FOUND = "store.attribute.notfound";
    public static final String STORE_NAME_UNIQUE = "store.name.unique";
    public static final String STORE_EMAIL_UNIQUE = "store.email.unique";

    public static final String STORE_ADDRESS_NAME_EMPTY = "store.address.name.empty";
    public static final String STORE_ADDRESS_FIRST_NAME_EMPTY = "store.address.first.name.empty";
    public static final String STORE_ADDRESS_LAST_NAME_EMPTY = "store.address.last.name.empty";
    public static final String STORE_ADDRESS_COUNTRY_ID_EMPTY = "store.address.country.empty";
    public static final String STORE_ADDRESS_STORE_ID_EMPTY = "store.address.store.empty";
    public static final String STORE_ADDRESS_NAME_GREATER_LENGTH = "store.address.name.greater.length";
    public static final String STORE_ADDRESS_FIRST_NAME_GREATER_LENGTH = "store.address.first.name.greater.length";
    public static final String STORE_ADDRESS_LAST_NAME_GREATER_LENGTH = "store.address.last.name.greater.length";
    public static final String STORE_ADDRESS_ADD_LINE1_GREATER_LENGTH = "store.address.addline1.greater.length";
    public static final String STORE_ADDRESS_ADD_LINE2_GREATER_LENGTH = "store.address.addline2.greater.length";
    public static final String STORE_ADDRESS_ZIP_GREATER_LENGTH = "store.address.zip.greater.length";
    public static final String STORE_ADDRESS_PHONE_NO_GREATER_LENGTH = "store.address.phone.number.greater.length";

    public static final String STORE_ADDRESS_DELETED = "store.address.deleted";

    public static final String STORE_PHOTO_DELETED = "store.photo.deleted";
    public static final String STORE_PHOTO_NOT_FOUND = "store.photo.notfound";
    public static final String STORE_PHOTO_PATH_EMPTY = "store.photo.path.empty";
    public static final String STORE_PHOTO_STORE_EMPTY = "store.photo.store.empty";
    public static final String STORE_PHOTO_MORE_PHOTOS = "store.photo.more.photos";

    public static final String STORE_LINK_DELETED = "store.link.deleted";
    public static final String STORE_LINK_NOT_FOUND = "link.notfound";
    public static final String STORE_LINK_STORE_EMPTY = "store.link.store.empty";
    public static final String STORE_LINK_URL_EMPTY = "store.link.url.empty";
    public static final String STORE_LINK_TYPE_EMPTY = "store.link.type.empty";
    public static final String STORE_LINK_TYPE_VALID = "store.link.type.valid";
    public static final String STORE_LINK_EXIST = "store.link.exist";

    public static final String BUSINESS_PROFILE_NOT_FOUND = "business.profile.notfound";
    public static final String BUSINESS_PROFILE_NAME_EMPTY = "business.profile.name.empty";
    public static final String BUSINESS_PROFILE_NAME_GREATER_LENGTH = "business.profile.name.greater.length";
    public static final String BUSINESS_PROFILE_SUPPORT_EMAIL_EMPTY = "business.profile.support.email.empty";
    public static final String BUSINESS_PROFILE_SUPPORT_EMAIL_GREATER_LENGTH = "business.profile.support.email.greater.length";
    public static final String BUSINESS_PROFILE_SUPPORT_PHONE_EMPTY = "business.profile.support.phone.empty";
    public static final String BUSINESS_PROFILE_STORE_NOT_FOUND = "business.profile.store.notfound";
    public static final String BUSINESS_PROFILE_SUPPORT_PHONE_GREATER_LENGTH = "business.profile.support.phone.greater.length";
    public static final String BUSINESS_PROFILE_LEGAL_FIRSTNAME_EMPTY = "business.profile.legal.first.name.empty";
    public static final String BUSINESS_PROFILE_LEGAL_FIRSTNAME_GREATER_LENGTH = "business.profile.legal.first.name.greater.length";
    public static final String BUSINESS_PROFILE_LEGAL_LASTNAME_EMPTY = "business.profile.legal.last.name.empty";
    public static final String BUSINESS_PROFILE_LEGAL_LASTNAME_GREATER_LENGTH = "business.profile.legal.last.name.greater.length";
    public static final String BUSINESS_PROFILE_DATE_OF_BIRTH_EMPTY = "business.profile.date.of.birth.empty";

    public static final String CATEGORY_NAME_EMPTY = "category.name.empty";
    public static final String CATEGORY_NAME_GREATER_LENGTH = "category.name.greater.length";
    public static final String CATEGORY_NAME_UNIQUE = "category.name.unique";
    public static final String PARENT_CATEGORY_NOT_FOUND = "parentCategory.notfound";
    public static final String CATEGORY_NOT_FOUND = "category.notfound";
    public static final String CATEGORY_DELETE_FAIL = "category.delete.fail";
}
