package com.fittrack.service;


import com.fittrack.service.impl.RefreshTokenServiceImpl;
import com.fittrack.entity.RefreshToken;
import com.fittrack.repository.RefreshTokenRepository;
import com.fittrack.exception.UnauthorizedException;
import com.fittrack.util.TokenUtils;
import com.fittrack.config.AppProperties;
import com.fittrack.entity.User;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.Instant;
import java.util.UUID;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.RefreshTokenServiceImpl}.
 */
public interface RefreshTokenService {

    /** Result of a successful rotation: the owning user plus the new raw token. */
    public record Rotation(User user, String rawToken) {
    }

    String issue(User user, String userAgent);

    Rotation rotate(String rawToken, String userAgent);

    void revoke(String rawToken);

    void revokeAllForUser(Long userId);
}
