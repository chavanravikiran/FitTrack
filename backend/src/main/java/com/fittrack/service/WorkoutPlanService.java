package com.fittrack.service;


import com.fittrack.service.impl.WorkoutPlanServiceImpl;
import com.fittrack.entity.BillingEnums.Feature;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.entity.Exercise;
import com.fittrack.repository.ExerciseRepository;
import com.fittrack.dto.FitnessContext;
import com.fittrack.security.CurrentUserService;
import com.fittrack.repository.UserRepository;
import com.fittrack.dto.WorkoutDtos.PlanDto;
import com.fittrack.dto.WorkoutDtos.PlanExerciseDto;
import com.fittrack.entity.WorkoutExercise;
import com.fittrack.entity.WorkoutPlan;
import com.fittrack.entity.WorkoutPlan.Status;
import com.fittrack.repository.WorkoutPlanRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.WorkoutPlanServiceImpl}.
 */
public interface WorkoutPlanService {

    PlanDto activePlan();

    WorkoutPlan activePlanEntity(Long userId);

    PlanDto regenerate();

    PlanExerciseDto swapExercise(Long planExerciseId, Long newExerciseId);
}
