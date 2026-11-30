package com.fittrack.service;


import com.fittrack.service.impl.NutritionServiceImpl;
import com.fittrack.entity.AssessmentEnums.DietPreference;
import com.fittrack.dto.PageResponse;
import com.fittrack.exception.BusinessRuleException;
import com.fittrack.exception.ResourceNotFoundException;
import com.fittrack.dto.NutritionDtos.AddItemRequest;
import com.fittrack.dto.NutritionDtos.DailyTotalsDto;
import com.fittrack.dto.NutritionDtos.DayNutritionDto;
import com.fittrack.dto.NutritionDtos.FoodDto;
import com.fittrack.dto.NutritionDtos.FoodRequest;
import com.fittrack.dto.NutritionDtos.MealDto;
import com.fittrack.dto.NutritionDtos.MealItemDto;
import com.fittrack.dto.NutritionDtos.SuggestionDto;
import com.fittrack.dto.NutritionDtos.Totals;
import com.fittrack.entity.MealRecord;
import com.fittrack.entity.MealRecord.MealType;
import com.fittrack.entity.MealRecordItem;
import com.fittrack.entity.NutritionFood;
import com.fittrack.entity.NutritionFood.Category;
import com.fittrack.entity.NutritionFood.DietType;
import com.fittrack.repository.MealRecordRepository;
import com.fittrack.repository.NutritionFoodRepository;
import com.fittrack.dto.FitnessContext;
import com.fittrack.dto.RecommendationDtos.DailyTargets;
import com.fittrack.security.CurrentUserService;
import com.fittrack.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.EnumSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;


/**
 * Service contract. Implementation: {@link com.fittrack.service.impl.NutritionServiceImpl}.
 */
public interface NutritionService {

    public static final String DISCLAIMER = "Calories and macros are approximate estimates for typical home-cooked "
            + "servings, not medical or dietary advice. Portion sizes and recipes vary.";

    PageResponse<FoodDto> searchFoods(String q, Category category, DietType diet, int page, int size);

    FoodDto createCustomFood(FoodRequest req);

    void deleteCustomFood(Long id);

    PageResponse<FoodDto> systemFoods(int page, int size);

    FoodDto createSystemFood(FoodRequest req);

    FoodDto updateSystemFood(Long id, FoodRequest req, boolean active);

    DayNutritionDto day(LocalDate requestedDate);

    DayNutritionDto addItem(LocalDate date, MealType type, AddItemRequest req);

    DayNutritionDto updateItem(Long itemId, BigDecimal servings);

    DayNutritionDto deleteItem(Long itemId);

    List<DailyTotalsDto> summary(int days);

    List<SuggestionDto> suggestions(MealType mealType);
}
