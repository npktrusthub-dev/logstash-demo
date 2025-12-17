package com.narola.productservice.service.interfaces;

import com.fasterxml.jackson.core.JsonProcessingException;

import java.util.Map;

public interface IKeycloakService {

    Map<String, String> getEmailFromToken(String token) throws JsonProcessingException;
}
