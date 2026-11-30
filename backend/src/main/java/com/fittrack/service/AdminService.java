package com.fittrack.service;


import com.fittrack.service.impl.AdminServiceImpl;
import com.fittrack.dto.AdminDtos.AdminStats;
import com.fittrack.dto.AdminDtos.AdminUserDetail;
import com.fittrack.dto.AdminDtos.AdminUserRow;
import com.fittrack.dto.AdminDtos.DayCount;
import com.fittrack.dto.AdminDtos.GrantRequest;
import com.fittrack.dto.AdminDtos.PlanUpdateRequest;
import com.fittrack.dto.AdminDtos.SubscriptionHistoryDto;
import com.fittrack.repository.AdminQueryRepository;
import com.fittrack.dto.BillingDtos.FeatureDto;
import com.fittrack.dto.BillingDtos.PaymentDto;
import com.fittrack.dto.BillingDtos.PlanDto;
import com.fittrack.entity.BillingEnums.BillingCycle;
import com.fittrack.entity.BillingEnums.PaymentStatus;
import com.fittrack.entity.BillingEnums.SubscriptionStatus;
import com.fittrack.entity.PlanFeature;
import com.fittrack.entity.Subscription;
import com.fittrack.entity.SubscriptionPlan;
import com.fittrack.gateway.PaymentGateway;
import com.fittrack.mapper.BillingMapper;
import com.fittrack.repository.PaymentRepository;
import com.fittrack.repository.SubscriptionPlanRepository;
import com.fittrack.repository.SubscriptionRepository;
import com.fittrack.dto.PageResponse;
import com.fittrack.exception.BadRequestException;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.sql.Date;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.AdminServiceImpl}.
 */
public interface AdminService {

    AdminStats stats();

    PageResponse<AdminUserRow> users(String query, String planCode, String status, int page, int size);

    AdminUserDetail userDetail(Long id);

    AdminUserRow setEnabled(Long id, boolean enabled);

    AdminUserRow grant(Long id, GrantRequest request);

    AdminUserRow revoke(Long id);

    List<PlanDto> plans();

    PlanDto updatePlan(String code, PlanUpdateRequest req);

    PageResponse<PaymentDto> payments(PaymentStatus status, int page, int size);
}
