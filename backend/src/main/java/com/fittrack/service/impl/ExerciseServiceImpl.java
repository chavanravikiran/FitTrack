package com.fittrack.service.impl;


import com.fittrack.service.ExerciseService;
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

@Service
@RequiredArgsConstructor
public class ExerciseServiceImpl implements ExerciseService {

    private final ExerciseRepository exerciseRepository;
    private final MuscleGroupRepository muscleGroupRepository;
    private final ExerciseVideoRepository videoRepository;

    @Transactional(readOnly = true)
    public List<MuscleGroupDto> muscleGroups() {
        return muscleGroupRepository.findAllByOrderBySortOrderAsc().stream().map(ExerciseMapper::toDto).toList();
    }

    /** Filters the (small) active catalog in memory. */
    @Transactional(readOnly = true)
    public List<ExerciseSummary> search(String muscle, Difficulty difficulty, String equipment, String query) {
        String q = StringUtils.hasText(query) ? query.trim().toLowerCase(Locale.ROOT) : null;
        return exerciseRepository.findActiveCatalog().stream()
                .filter(e -> !StringUtils.hasText(muscle) || e.getPrimaryMuscleGroup().getCode().equalsIgnoreCase(muscle))
                .filter(e -> difficulty == null || e.getDifficulty() == difficulty)
                .filter(e -> !StringUtils.hasText(equipment)
                        || e.getEquipment().stream().anyMatch(eq -> eq.getCode().equalsIgnoreCase(equipment)))
                .filter(e -> q == null || e.getName().toLowerCase(Locale.ROOT).contains(q))
                .map(ExerciseMapper::toSummary)
                .toList();
    }

    @Transactional(readOnly = true)
    public ExerciseDetail detail(Long id) {
        Exercise e = exerciseRepository.findWithDetailsById(id)
                .filter(Exercise::isActive)
                .orElseThrow(() -> ResourceNotFoundException.of("Exercise", id));
        return ExerciseMapper.toDetail(e, videoRepository.findFirstByExerciseIdAndActiveTrue(id).map(v -> v.getId()).orElse(null));
    }

    @Transactional(readOnly = true)
    public List<ExerciseSummary> alternatives(Long id) {
        Exercise e = exerciseRepository.findWithDetailsById(id)
                .orElseThrow(() -> ResourceNotFoundException.of("Exercise", id));
        return e.getAlternatives().stream().filter(Exercise::isActive)
                .sorted(Comparator.comparing(Exercise::getName)).map(ExerciseMapper::toSummary).toList();
    }
}
