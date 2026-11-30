package com.fittrack.service;


import com.fittrack.service.impl.WorkoutSessionServiceImpl;
import com.fittrack.entity.SleepRecord;
import com.fittrack.repository.SleepRecordRepository;
import com.fittrack.dto.PageResponse;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.entity.Exercise;
import com.fittrack.repository.ExerciseRepository;
import com.fittrack.mapper.ExerciseMapper;
import com.fittrack.dto.FitnessContext;
import com.fittrack.security.CurrentUserService;
import com.fittrack.repository.UserRepository;
import com.fittrack.dto.WorkoutDtos.CalendarEntryDto;
import com.fittrack.dto.WorkoutDtos.CompleteRequest;
import com.fittrack.dto.WorkoutDtos.DayStatus;
import com.fittrack.dto.WorkoutDtos.DayWorkoutDto;
import com.fittrack.dto.WorkoutDtos.HistoryItemDto;
import com.fittrack.dto.WorkoutDtos.PersonalRecordDto;
import com.fittrack.dto.WorkoutDtos.SessionExerciseDto;
import com.fittrack.dto.WorkoutDtos.SetLogDto;
import com.fittrack.dto.WorkoutDtos.SetLogRequest;
import com.fittrack.dto.WorkoutDtos.SummaryDto;
import com.fittrack.entity.PersonalRecord;
import com.fittrack.entity.PersonalRecord.RecordType;
import com.fittrack.entity.WorkoutExercise;
import com.fittrack.entity.WorkoutPlan;
import com.fittrack.entity.WorkoutPlanDay;
import com.fittrack.entity.WorkoutSession;
import com.fittrack.entity.WorkoutSession.Status;
import com.fittrack.entity.WorkoutSessionExercise;
import com.fittrack.repository.PersonalRecordRepository;
import com.fittrack.repository.WorkoutSessionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.time.Clock;
import java.time.DayOfWeek;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.time.temporal.TemporalAdjusters;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.WorkoutSessionServiceImpl}.
 */
public interface WorkoutSessionService {

    DayWorkoutDto day(LocalDate requestedDate, Long planDayId);

    List<CalendarEntryDto> calendar(LocalDate from, LocalDate to);

    SummaryDto summary();

    PageResponse<HistoryItemDto> history(int page, int size);

    List<PersonalRecordDto> personalRecords();

    DayWorkoutDto start(LocalDate date, Long planDayId);

    DayWorkoutDto logSets(Long sessionId, List<SetLogRequest> sets);

    DayWorkoutDto complete(Long sessionId, CompleteRequest req);

    CalendarEntryDto skip(LocalDate date, Long planDayId, String reason);

    CalendarEntryDto reschedule(LocalDate date, Long planDayId, LocalDate newDate);
}
