package com.fittrack.service;


import com.fittrack.service.impl.ProfileServiceImpl;
import com.fittrack.entity.FitnessGoal;
import com.fittrack.repository.FitnessGoalRepository;
import com.fittrack.entity.WeightRecord;
import com.fittrack.repository.WeightRecordRepository;
import com.fittrack.exception.BadRequestException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.util.BodyMetrics;
import com.fittrack.security.CurrentUserService;
import com.fittrack.util.ImageProcessor;
import com.fittrack.dto.ProfileDtos.ProfileResponse;
import com.fittrack.dto.ProfileDtos.UpdateProfileRequest;
import com.fittrack.entity.ThemePreference;
import com.fittrack.entity.User;
import com.fittrack.entity.UserProfile;
import com.fittrack.repository.UserProfileRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.Clock;
import java.time.LocalDate;
import java.util.Set;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.ProfileServiceImpl}.
 */
public interface ProfileService {

    ProfileResponse getMyProfile();

    ProfileResponse update(UpdateProfileRequest req);

    ProfileResponse updateTheme(ThemePreference theme);

    ProfileResponse uploadPhoto(MultipartFile file);

    byte[] getPhoto();

    void deletePhoto();
}
