package com.fittrack.service;


import com.fittrack.service.impl.AssessmentServiceImpl;
import com.fittrack.dto.AssessmentDtos.AssessmentRequest;
import com.fittrack.dto.AssessmentDtos.AssessmentResponse;
import com.fittrack.dto.AssessmentDtos.AssessmentSummary;
import com.fittrack.dto.AssessmentDtos.EquipmentDto;
import com.fittrack.dto.AssessmentDtos.LimitationDto;
import com.fittrack.entity.Equipment;
import com.fittrack.entity.FitnessAssessment;
import com.fittrack.entity.Limitation;
import com.fittrack.mapper.AssessmentMapper;
import com.fittrack.repository.EquipmentRepository;
import com.fittrack.repository.FitnessAssessmentRepository;
import com.fittrack.dto.PageResponse;
import com.fittrack.exception.BadRequestException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.util.DayMask;
import com.fittrack.security.CurrentUserService;
import com.fittrack.entity.User;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.AssessmentServiceImpl}.
 */
public interface AssessmentService {

    List<EquipmentDto> listEquipment();

    AssessmentResponse getCurrent();

    AssessmentResponse getById(Long id);

    PageResponse<AssessmentSummary> history(int page, int size);

    AssessmentResponse reassess(AssessmentRequest request);

    FitnessAssessment createVersion(User user, AssessmentRequest request);
}
