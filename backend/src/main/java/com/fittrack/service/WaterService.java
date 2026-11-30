package com.fittrack.service;


import com.fittrack.service.impl.WaterServiceImpl;
import com.fittrack.dto.ActivityDtos.WaterDayDto;
import com.fittrack.dto.ActivityDtos.WaterEntryDto;
import com.fittrack.dto.ActivityDtos.WaterGoalRequest;
import com.fittrack.dto.ActivityDtos.WaterHistoryDayDto;
import com.fittrack.entity.WaterDailyGoal;
import com.fittrack.entity.WaterIntakeEntry;
import com.fittrack.repository.WaterDailyGoalRepository;
import com.fittrack.repository.WaterIntakeEntryRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.dto.RecommendationDtos.DailyTargets;
import com.fittrack.security.CurrentUserService;
import com.fittrack.repository.UserRepository;
import com.fittrack.entity.WorkoutPlan;
import com.fittrack.repository.WorkoutPlanRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.Clock;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.WaterServiceImpl}.
 */
public interface WaterService {

    WaterDayDto add(int amountMl, LocalDate requestedDate);

    WaterDayDto delete(Long entryId);

    WaterDayDto setGoal(LocalDate date, WaterGoalRequest req);

    WaterDayDto day(LocalDate requestedDate);

    List<WaterHistoryDayDto> history(int days);
}
