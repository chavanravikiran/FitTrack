package com.fittrack.service;


import com.fittrack.service.impl.CheckoutServiceImpl;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fittrack.dto.BillingDtos.CheckoutRequest;
import com.fittrack.dto.BillingDtos.CheckoutResponse;
import com.fittrack.dto.BillingDtos.SubscriptionDto;
import com.fittrack.dto.BillingDtos.VerifyPaymentRequest;
import com.fittrack.entity.BillingEnums.BillingCycle;
import com.fittrack.entity.BillingEnums.PaymentProvider;
import com.fittrack.entity.BillingEnums.PaymentStatus;
import com.fittrack.entity.Payment;
import com.fittrack.entity.Subscription;
import com.fittrack.entity.SubscriptionPlan;
import com.fittrack.gateway.PaymentGateway;
import com.fittrack.mapper.BillingMapper;
import com.fittrack.repository.PaymentRepository;
import com.fittrack.repository.SubscriptionPlanRepository;
import com.fittrack.exception.BadRequestException;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.exception.ServiceUnavailableException;
import com.fittrack.config.AppProperties;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.time.Clock;
import java.util.Map;
import java.util.Optional;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.CheckoutServiceImpl}.
 */
public interface CheckoutService {

    CheckoutResponse createCheckout(CheckoutRequest request);

    SubscriptionDto verify(VerifyPaymentRequest request);

    boolean handleWebhook(String rawBody, String signature);
}
