package com.fittrack.service;


import com.fittrack.service.impl.BillingServiceImpl;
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


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.BillingServiceImpl}.
 */
public interface BillingService {

    List<PlanDto> publicPlans();

    BillingConfigDto config();

    SubscriptionDto mySubscription();

    PageResponse<PaymentDto> myPayments(int page, int size);
}
