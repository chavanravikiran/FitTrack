package com.fittrack.mapper;

import com.fittrack.dto.GoalDtos.GoalResponse;
import com.fittrack.entity.FitnessGoal;
import org.mapstruct.Mapper;

@Mapper
public interface GoalMapper {

    GoalResponse toResponse(FitnessGoal goal);
}
