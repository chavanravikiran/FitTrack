package com.fittrack.service;


import com.fittrack.service.impl.AuthServiceImpl;
import com.fittrack.dto.AuthDtos.AuthResponse;
import com.fittrack.dto.AuthDtos.AuthResult;
import com.fittrack.dto.AuthDtos.ChangePasswordRequest;
import com.fittrack.dto.AuthDtos.LoginRequest;
import com.fittrack.dto.AuthDtos.RegisterRequest;
import com.fittrack.dto.AuthDtos.UserSummary;
import com.fittrack.entity.Subscription;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.DuplicateResourceException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.exception.UnauthorizedException;
import com.fittrack.config.AppProperties;
import com.fittrack.security.CurrentUserService;
import com.fittrack.security.JwtService;
import com.fittrack.security.UserPrincipal;
import com.fittrack.entity.RoleName;
import com.fittrack.entity.User;
import com.fittrack.entity.UserProfile;
import com.fittrack.repository.RoleRepository;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.Clock;
import java.util.Locale;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.AuthServiceImpl}.
 */
public interface AuthService {

    AuthResult register(RegisterRequest request, String userAgent);

    AuthResult login(LoginRequest request, String userAgent);

    AuthResult refresh(String rawRefreshToken, String userAgent);

    void logout(String rawRefreshToken);

    void changePassword(ChangePasswordRequest request);

    UserSummary currentUser();
}
