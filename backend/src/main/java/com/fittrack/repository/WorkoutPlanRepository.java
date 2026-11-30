package com.fittrack.repository;

import com.fittrack.entity.WorkoutPlan;
import com.fittrack.entity.WorkoutPlan.Status;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface WorkoutPlanRepository extends JpaRepository<WorkoutPlan, Long> {

    @EntityGraph(attributePaths = {"days"})
    Optional<WorkoutPlan> findByUserIdAndStatus(Long userId, Status status);
}
