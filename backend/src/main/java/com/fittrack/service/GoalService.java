package com.fittrack.service;


import com.fittrack.service.impl.GoalServiceImpl;
import com.fittrack.dto.GoalDtos.GoalRequest;
import com.fittrack.dto.GoalDtos.GoalResponse;
import com.fittrack.dto.GoalDtos.GoalUpdateRequest;
import com.fittrack.entity.FitnessGoal;
import com.fittrack.entity.FitnessGoal.GoalStatus;
import com.fittrack.entity.FitnessGoal.GoalType;
import com.fittrack.mapper.GoalMapper;
import com.fittrack.repository.FitnessGoalRepository;
import com.fittrack.entity.BillingEnums.Feature;
import com.fittrack.entity.WeightRecord;
import com.fittrack.repository.WeightRecordRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.util.BodyMetrics;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.User;
import com.fittrack.entity.UserProfile;
import com.fittrack.repository.UserProfileRepository;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.time.Clock;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.GoalServiceImpl}.
 */
public interface GoalService {

    List<GoalResponse> list(GoalStatus status);

    GoalResponse get(Long id);

    GoalResponse create(GoalRequest request);

    FitnessGoal createGoal(User user, GoalType type, String title, BigDecimal target, LocalDate targetDate);

    GoalResponse update(Long id, GoalUpdateRequest request);

    GoalResponse changeStatus(Long id, GoalStatus status);

    void delete(Long id);
}
