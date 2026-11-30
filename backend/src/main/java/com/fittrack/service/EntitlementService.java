package com.fittrack.service;


import com.fittrack.service.impl.EntitlementServiceImpl;
import com.fittrack.entity.BillingEnums.Feature;
import com.fittrack.entity.PlanFeature;
import com.fittrack.entity.SubscriptionPlan;
import com.fittrack.exception.PlanLimitException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.EntitlementServiceImpl}.
 */
public interface EntitlementService {

    SubscriptionPlan planOf(Long userId);

    boolean has(Long userId, Feature feature);

    Optional<PlanFeature> feature(Long userId, Feature feature);

    void requireFeature(Long userId, Feature feature, String featureLabel);

    void checkLimit(Long userId, Feature feature, long currentCount, String itemLabel);
}
