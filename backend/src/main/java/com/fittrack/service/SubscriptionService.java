package com.fittrack.service;


import com.fittrack.service.impl.SubscriptionServiceImpl;
import com.fittrack.entity.BillingEnums.BillingCycle;
import com.fittrack.entity.BillingEnums.SubscriptionSource;
import com.fittrack.entity.BillingEnums.SubscriptionStatus;
import com.fittrack.entity.Subscription;
import com.fittrack.entity.SubscriptionPlan;
import com.fittrack.repository.SubscriptionPlanRepository;
import com.fittrack.repository.SubscriptionRepository;
import com.fittrack.config.AppProperties;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.EnumSet;
import java.util.Optional;
import java.util.Set;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.SubscriptionServiceImpl}.
 */
public interface SubscriptionService {

    public static final Set<SubscriptionStatus> LIVE = EnumSet.of(SubscriptionStatus.ACTIVE, SubscriptionStatus.TRIALING);

    Subscription startForNewUser(User user);

    Subscription current(Long userId);

    Subscription activatePaid(User user, SubscriptionPlan plan, BillingCycle cycle);

    Subscription grant(Long userId, SubscriptionPlan plan, int days, String note);

    Subscription revertToFree(Long userId, String reason);

    void expireIfDue(Long subscriptionId);

    SubscriptionPlan freePlan();
}
