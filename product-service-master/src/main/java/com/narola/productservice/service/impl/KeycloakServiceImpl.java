package com.narola.productservice.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.narola.productservice.common.utils.SecurityUtils;
import com.narola.productservice.service.interfaces.IKeycloakService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.Map;

import static com.narola.productservice.common.constants.KeycloakConstants.*;

@Service
public class KeycloakServiceImpl implements IKeycloakService {

    @Value("${application.keycloak.url}")
    String keycloakUrl;

    @Value("${application.keycloak.credentials.grant_type}")
    String grantType;

    @Value("${application.keycloak.credentials.client_id}")
    String clientId;

    @Value("${application.keycloak.credentials.username}")
    String username;

    @Value("${application.keycloak.credentials.password}")
    String password;

    @Value("${application.keycloak.credentials.client_secret}")
    String clientSecret;

    @Override
    public Map<String, String> getEmailFromToken(String token) throws JsonProcessingException {
        RestTemplate restTemplate = new RestTemplate();
        String tokenEndpoint = keycloakUrl + USER_INFO_URL;
        ObjectMapper mapper = new ObjectMapper();
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.add(AUTH_HEADER, AUTH_BEARER + token);

        HttpEntity<String> entity = new HttpEntity<>(null, headers);

        String response =
                restTemplate.exchange(tokenEndpoint, HttpMethod.GET, entity, String.class).getBody();

        SecurityUtils.setToken(token);
        return mapper.readValue(response, Map.class);
    }
}
