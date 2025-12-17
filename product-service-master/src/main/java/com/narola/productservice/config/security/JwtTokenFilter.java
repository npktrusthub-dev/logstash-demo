package com.narola.productservice.config.security;

import com.narola.productservice.common.utils.Message;
import com.narola.productservice.service.interfaces.IKeycloakService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.util.Map;

import static com.narola.productservice.common.constants.MessageKeys.*;

@Component
@Slf4j
public class JwtTokenFilter extends OncePerRequestFilter {

    private final UserDetailsService userService;
    private final IKeycloakService keycloakService;

    public JwtTokenFilter(UserDetailsService userService, IKeycloakService keycloakService) {
        this.userService = userService;
        this.keycloakService = keycloakService;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain) throws ServletException, java.io.IOException {
        String requestTokenHeader = request.getHeader("Authorization");
        if (requestTokenHeader == null) {
            log.warn("TokenHeaderNotExist" + request.getRequestURI());
            request.setAttribute(AUTH_TOKEN_EXCEPTION_HEADER, Message.get(AUTH_TOKEN_NOT_FOUND));
        } else {
            try {
                String jwtToken = requestTokenHeader.substring(7);
                Map<String, String> userAttributes = keycloakService.getEmailFromToken(jwtToken);
                String username = userAttributes.get("preferred_username");
                String userId = userAttributes.get("sub");
                if (SecurityContextHolder.getContext().getAuthentication() == null) {
                    UserDetails userDetails = this.userService.loadUserByUsername(username);
                    UsernamePasswordAuthenticationToken usernamePasswordAuthenticationToken =
                            new UsernamePasswordAuthenticationToken(userDetails, userId,
                                    userDetails.getAuthorities());
                    usernamePasswordAuthenticationToken
                            .setDetails(new WebAuthenticationDetailsSource().buildDetails(request));

                    SecurityContextHolder.getContext().setAuthentication(usernamePasswordAuthenticationToken);
                }
            } catch (Exception e) {
                log.warn("TokenInvalidException:" + e.getMessage() + request.getRequestURI());
                request.setAttribute(AUTH_TOKEN_EXCEPTION_HEADER, Message.get(AUTH_EXCEPTION_MESSAGE));
            }
        }
        filterChain.doFilter(request, response);
    }

}
