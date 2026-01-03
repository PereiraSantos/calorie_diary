import 'package:calorie_diary/database/app_database.dart';
import 'package:calorie_diary/model/food.dart';
import 'package:calorie_diary/model/kcal_food.dart';
import 'package:calorie_diary/model/list_meal_food.dart';
import 'package:calorie_diary/model/type_meal.dart';
import 'package:calorie_diary/usercases/observer_state_global.dart';

class FindMeal {
  Future<List<MealFood>?> findAllFoods() async {
    List<MealFood> mealFoods = [];

    final database = await getInstance();

    List<TypeMeal> typeMeals = await database.typeMealDao.findAllTypeMeals() ?? [];

    KcalFood? kcalFood = await database.kcalFoodDao.findKcalFoodById();

    int totalKcal = 0;

    for (TypeMeal item in typeMeals) {
      List<Food> foods = await database.foodDao.findFoodByidTypeMeal(item.id!) ?? [];
      int kcal = 0;
      for (var e in foods) {
        if (e.selected) kcal = kcal + e.kcal;
      }

      totalKcal = totalKcal + kcal;

      if (foods.isNotEmpty) mealFoods.add(MealFood(item, foods, kcal));
    }

    ObserverStateGlobal().kcalTotal.update(totalKcal);
    ObserverStateGlobal().kcalTotal.updateKcal(kcalFood?.value ?? 0);

    return mealFoods;
  }
}
