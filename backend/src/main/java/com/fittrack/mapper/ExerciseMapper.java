package com.fittrack.mapper;

import com.fittrack.entity.Equipment;
import com.fittrack.dto.ExerciseDtos.ExerciseDetail;
import com.fittrack.dto.ExerciseDtos.ExerciseSummary;
import com.fittrack.dto.ExerciseDtos.MuscleGroupDto;
import com.fittrack.entity.Exercise;
import com.fittrack.entity.MuscleGroup;

import java.util.Comparator;

/** Entity to DTO mapping for the exercise catalog (shared by workouts and videos). */
public final class ExerciseMapper {

    private ExerciseMapper() {
    }

    public static MuscleGroupDto toDto(MuscleGroup m) {
        return new MuscleGroupDto(m.getCode(), m.getName());
    }

    public static ExerciseSummary toSummary(Exercise e) {
        return new ExerciseSummary(e.getId(), e.getName(), e.getSlug(), toDto(e.getPrimaryMuscleGroup()), e.getDifficulty(),
                e.getLocation(), e.getEquipment().stream().map(Equipment::getCode).sorted().toList(),
                e.getDefaultSets(), e.getDefaultReps(), e.getDefaultDurationSec(), e.getDefaultRestSec(), e.isDurationBased());
    }

    public static ExerciseDetail toDetail(Exercise e, Long videoId) {
        return new ExerciseDetail(toSummary(e), e.getDescription(), e.getInstructions(), e.getCommonMistakes(),
                e.getSafetyPrecautions(),
                e.getSecondaryMuscles().stream().sorted(Comparator.comparingInt(MuscleGroup::getSortOrder))
                        .map(ExerciseMapper::toDto).toList(),
                e.getContraindications().stream().sorted().toList(),
                e.getAlternatives().stream().filter(Exercise::isActive).sorted(Comparator.comparing(Exercise::getName))
                        .map(ExerciseMapper::toSummary).toList(),
                videoId);
    }
}
