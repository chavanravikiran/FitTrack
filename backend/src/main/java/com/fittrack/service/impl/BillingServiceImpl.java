package com.fittrack.service.impl;


import com.fittrack.service.BillingService;
import com.fittrack.service.SubscriptionService;
import com.fittrack.dto.BillingDtos.BillingConfigDto;
import com.fittrack.dto.BillingDtos.PaymentDto;
import com.fittrack.dto.BillingDtos.PlanDto;
import com.fittrack.dto.BillingDtos.SubscriptionDto;
import com.fittrack.gateway.PaymentGateway;
import com.fittrack.mapper.BillingMapper;
import com.fittrack.repository.PaymentRepository;
import com.fittrack.repository.SubscriptionPlanRepository;
import com.fittrack.dto.PageResponse;
import com.fittrack.config.AppProperties;
import com.fittrack.security.CurrentUserService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.util.List;

/** Read-side billing queries for the signed-in user and the public pricing page. */
@Service
@RequiredArgsConstructor
public class BillingServiceImpl implements BillingService {

    private final SubscriptionPlanRepository planRepository;
    private final PaymentRepository paymentRepository;
    private final SubscriptionService subscriptionService;
    private final PaymentGateway gateway;
    private final BillingMapper mapper;
    private final CurrentUserService currentUser;
    private final AppProperties props;
    private final Clock clock;

    @Transactional(readOnly = true)
    public List<PlanDto> publicPlans() {
        return planRepository.findByActiveTrueOrderBySortOrderAsc().stream().map(mapper::toDto).toList();
    }

    public BillingConfigDto config() {
        return new BillingConfigDto(gateway.isConfigured(), props.getBilling().getTrialDays(), "RAZORPAY");
    }

    @Transactional
    public SubscriptionDto mySubscription() {
        return mapper.toDto(subscriptionService.current(currentUser.userId()), clock.instant());
    }

    @Transactional(readOnly = true)
    public PageResponse<PaymentDto> myPayments(int page, int size) {
        return PageResponse.of(paymentRepository.findByUserIdOrderByCreatedAtDesc(
                currentUser.userId(), PageRequest.of(page, size)), mapper::toDto);
    }
}
