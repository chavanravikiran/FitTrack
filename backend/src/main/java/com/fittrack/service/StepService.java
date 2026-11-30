package com.fittrack.service;


import com.fittrack.service.impl.StepServiceImpl;
import com.fittrack.dto.ActivityDtos.ActivityDayDto;
import com.fittrack.dto.ActivityDtos.ActivitySummaryDto;
import com.fittrack.dto.ActivityDtos.HealthImportRequest;
import com.fittrack.dto.ActivityDtos.StepEntryRequest;
import com.fittrack.entity.DailyActivityRecord;
import com.fittrack.entity.DailyActivityRecord.Source;
import com.fittrack.repository.DailyActivityRecordRepository;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.dto.FitnessContext;
import com.fittrack.security.CurrentUserService;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.StepServiceImpl}.
 */
public interface StepService {

    ActivityDayDto record(LocalDate date, StepEntryRequest req);

    List<ActivityDayDto> importFromHealthApp(HealthImportRequest req);

    ActivitySummaryDto summary(int days);
}
