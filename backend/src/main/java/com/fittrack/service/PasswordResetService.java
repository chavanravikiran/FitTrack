package com.fittrack.service;


import com.fittrack.service.impl.PasswordResetServiceImpl;
import com.fittrack.entity.PasswordResetToken;
import com.fittrack.repository.PasswordResetTokenRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.util.TokenUtils;
import com.fittrack.config.AppProperties;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.Clock;
import java.time.Instant;
import java.util.Optional;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.PasswordResetServiceImpl}.
 */
public interface PasswordResetService {

    void requestReset(String rawEmail);

    void resetPassword(String rawToken, String newPassword);
}
