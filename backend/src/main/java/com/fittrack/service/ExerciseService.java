package com.fittrack.service;


import com.fittrack.service.impl.ExerciseServiceImpl;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.dto.ExerciseDtos.ExerciseDetail;
import com.fittrack.dto.ExerciseDtos.ExerciseSummary;
import com.fittrack.dto.ExerciseDtos.MuscleGroupDto;
import com.fittrack.entity.Exercise;
import com.fittrack.entity.Exercise.Difficulty;
import com.fittrack.mapper.ExerciseMapper;
import com.fittrack.repository.ExerciseRepository;
import com.fittrack.repository.MuscleGroupRepository;
import com.fittrack.repository.ExerciseVideoRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.Comparator;
import java.util.List;
import java.util.Locale;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.ExerciseServiceImpl}.
 */
public interface ExerciseService {

    List<MuscleGroupDto> muscleGroups();

    List<ExerciseSummary> search(String muscle, Difficulty difficulty, String equipment, String query);

    ExerciseDetail detail(Long id);

    List<ExerciseSummary> alternatives(Long id);
}
