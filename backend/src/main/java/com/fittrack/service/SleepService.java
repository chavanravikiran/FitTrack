package com.fittrack.service;


import com.fittrack.service.impl.SleepServiceImpl;
import com.fittrack.dto.ActivityDtos.RecoveryDto;
import com.fittrack.dto.ActivityDtos.SleepDto;
import com.fittrack.dto.ActivityDtos.SleepRequest;
import com.fittrack.entity.SleepRecord;
import com.fittrack.repository.SleepRecordRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.dto.FitnessContext;
import com.fittrack.security.CurrentUserService;
import com.fittrack.repository.UserRepository;
import com.fittrack.entity.WorkoutSession;
import com.fittrack.repository.WorkoutSessionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.SleepServiceImpl}.
 */
public interface SleepService {

    SleepDto record(LocalDate wakeDate, SleepRequest req);

    List<SleepDto> history(int days);

    void delete(LocalDate date);

    RecoveryDto recovery();
}
