package com.fittrack.service.impl;

import com.fittrack.entity.NutritionFood.DietType;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class NutritionRulesTest {

    @Test
    void dietCompatibility() {
        assertThat(NutritionServiceImpl.compatible(DietType.VEGAN)).containsExactly(DietType.VEGAN);
        assertThat(NutritionServiceImpl.compatible(DietType.VEGETARIAN)).containsExactlyInAnyOrder(DietType.VEGAN, DietType.VEGETARIAN);
        assertThat(NutritionServiceImpl.compatible(DietType.EGGETARIAN)).doesNotContain(DietType.NON_VEGETARIAN);
        assertThat(NutritionServiceImpl.compatible(DietType.NON_VEGETARIAN)).hasSize(4);
    }

    @Test
    void allergiesMapToFoodKeywords() {
        assertThat(NutritionServiceImpl.blockedKeywords("Peanuts, lactose intolerant"))
                .contains("peanut", "paneer", "milk", "curd");
        assertThat(NutritionServiceImpl.blockedKeywords(null)).isEmpty();
        assertThat(NutritionServiceImpl.blockedKeywords("none")).isEmpty();
    }
}
