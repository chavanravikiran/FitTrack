package com.fittrack.service;


import com.fittrack.service.impl.PlanGeneratorImpl;
import com.fittrack.entity.AssessmentEnums.BodyArea;
import com.fittrack.entity.AssessmentEnums.FitnessLevel;
import com.fittrack.entity.AssessmentEnums.PrimaryGoal;
import com.fittrack.entity.AssessmentEnums.WorkoutLocation;
import com.fittrack.entity.Equipment;
import com.fittrack.entity.FitnessAssessment;
import com.fittrack.entity.Limitation;
import com.fittrack.util.DayMask;
import com.fittrack.entity.Exercise;
import com.fittrack.util.TrainingRules;
import com.fittrack.util.TrainingRules.RepScheme;
import com.fittrack.util.TrainingRules.Split;
import com.fittrack.entity.WorkoutExercise;
import com.fittrack.entity.WorkoutPlan;
import com.fittrack.entity.WorkoutPlanDay;
import org.springframework.stereotype.Component;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.PlanGeneratorImpl}.
 */
public interface PlanGenerator {

    public record Input(FitnessAssessment assessment, Integer age, LocalDate startDate) {
    }

    WorkoutPlan generate(Input in, List<Exercise> catalog);

    boolean isEligible(Exercise e, FitnessAssessment a);
}
