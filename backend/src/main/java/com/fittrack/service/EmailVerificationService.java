package com.fittrack.service;


import com.fittrack.service.impl.EmailVerificationServiceImpl;
import com.fittrack.entity.EmailVerificationToken;
import com.fittrack.repository.EmailVerificationTokenRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.util.TokenUtils;
import com.fittrack.config.AppProperties;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.Clock;
import java.time.Instant;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.EmailVerificationServiceImpl}.
 */
public interface EmailVerificationService {

    void sendVerification(User user);

    void resendForCurrentUser();

    void verify(String rawToken);
}
