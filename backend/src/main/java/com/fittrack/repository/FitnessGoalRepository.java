package com.fittrack.repository;

import com.fittrack.entity.FitnessGoal;
import com.fittrack.entity.FitnessGoal.GoalStatus;
import com.fittrack.entity.FitnessGoal.GoalType;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface FitnessGoalRepository extends JpaRepository<FitnessGoal, Long> {

    List<FitnessGoal> findByUserIdOrderByStatusAscCreatedAtDesc(Long userId);

    List<FitnessGoal> findByUserIdAndStatusOrderByCreatedAtDesc(Long userId, GoalStatus status);

    Optional<FitnessGoal> findByIdAndUserId(Long id, Long userId);

    long countByUserIdAndStatus(Long userId, GoalStatus status);

    Optional<FitnessGoal> findByUserIdAndGoalTypeAndStatus(Long userId, GoalType goalType, GoalStatus status);
}
