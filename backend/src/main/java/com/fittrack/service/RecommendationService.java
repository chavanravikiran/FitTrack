package com.fittrack.service;


import com.fittrack.service.impl.RecommendationServiceImpl;
import com.fittrack.repository.DailyActivityRecordRepository;
import com.fittrack.entity.AssessmentEnums.ActivityLevel;
import com.fittrack.entity.AssessmentEnums.PrimaryGoal;
import com.fittrack.entity.FitnessAssessment;
import com.fittrack.entity.FitnessGoal.GoalStatus;
import com.fittrack.entity.FitnessGoal.GoalType;
import com.fittrack.repository.FitnessGoalRepository;
import com.fittrack.util.DayMask;
import com.fittrack.util.BodyMetrics;
import com.fittrack.dto.RecommendationDtos.DailyTargets;
import com.fittrack.dto.RecommendationDtos.RecommendationItem;
import com.fittrack.dto.RecommendationDtos.RecommendationResponse;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.UserProfile;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.RecommendationServiceImpl}.
 */
public interface RecommendationService {

    public static final String DISCLAIMER = "These are educational estimates based on common formulas, not medical "
            + "advice. Individual needs vary - adjust based on how you feel and consult a professional if you have a "
            + "medical condition, are pregnant or have an injury.";

    RecommendationResponse forCurrentUser();

    DailyTargets targetsFor(Long userId);
}
