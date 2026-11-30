package com.fittrack.service;


import com.fittrack.service.impl.OnboardingServiceImpl;
import com.fittrack.dto.AssessmentDtos.AssessmentRequest;
import com.fittrack.dto.AssessmentDtos.OnboardingRequest;
import com.fittrack.entity.AssessmentEnums.PrimaryGoal;
import com.fittrack.entity.FitnessGoal.GoalType;
import com.fittrack.entity.WeightRecord;
import com.fittrack.repository.WeightRecordRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.security.CurrentUserService;
import com.fittrack.dto.ProfileDtos.ProfileResponse;
import com.fittrack.entity.User;
import com.fittrack.entity.UserProfile;
import com.fittrack.repository.UserProfileRepository;
import com.fittrack.util.AgePolicy;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.LocalDate;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.OnboardingServiceImpl}.
 */
public interface OnboardingService {

    ProfileResponse complete(OnboardingRequest req);
}
