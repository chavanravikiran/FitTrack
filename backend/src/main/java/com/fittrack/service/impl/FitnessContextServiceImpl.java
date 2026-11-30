package com.fittrack.service.impl;


import com.fittrack.dto.FitnessContext;
import com.fittrack.service.FitnessContextService;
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

@Service
@RequiredArgsConstructor
public class FitnessContextServiceImpl implements FitnessContextService {

    private final UserProfileRepository profileRepository;
    private final FitnessAssessmentRepository assessmentRepository;
    private final WeightRecordRepository weightRepository;
    private final Clock clock;

    @Transactional(readOnly = true)
    public FitnessContext load(Long userId) {
        UserProfile profile = profileRepository.findByUserId(userId)
                .orElseThrow(() -> ResourceNotFoundException.of("Profile", userId));
        ZoneId zone = profile.zoneId();
        LocalDate today = LocalDate.now(clock.withZone(zone));
        return new FitnessContext(userId, profile,
                assessmentRepository.findByUserIdAndCurrentTrue(userId).orElse(null),
                weightRepository.findFirstByUserIdOrderByRecordDateDesc(userId).map(WeightRecord::getWeightKg).orElse(null),
                profile.ageOn(today), today, zone);
    }

    public LocalDate today(Long userId) {
        return profileRepository.findByUserId(userId)
                .map(p -> LocalDate.now(clock.withZone(p.zoneId())))
                .orElse(LocalDate.now(clock));
    }
}
