package com.fittrack.service;


import com.fittrack.dto.FitnessContext;
import com.fittrack.service.impl.FitnessContextServiceImpl;
import com.fittrack.repository.FitnessAssessmentRepository;
import com.fittrack.entity.WeightRecord;
import com.fittrack.repository.WeightRecordRepository;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.entity.UserProfile;
import com.fittrack.repository.UserProfileRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.FitnessContextServiceImpl}.
 */
public interface FitnessContextService {

    FitnessContext load(Long userId);

    LocalDate today(Long userId);
}
