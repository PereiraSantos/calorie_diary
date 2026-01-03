import 'package:calorie_diary/database/app_database.dart';
import 'package:calorie_diary/model/food.dart';
import 'package:calorie_diary/model/type_meal.dart';

class MealController {
  TypeMeal? mealSelected;

  void initTypeMeal(List<TypeMeal> optionMeal) => mealSelected = optionMeal.first;

  selectOptionMeal(bool selected, TypeMeal meal) => mealSelected = selected ? meal : null;

  Future<bool> register(String description, String observation, String grass, String kcal) async {
    try {
      final database = await getInstance();
      await database.foodDao.insertFood(
        Food(description: description, observation: observation, grass: int.parse(grass), kcal: int.parse(kcal), idTypeMeal: mealSelected!.id!),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<TypeMeal>?> findAllTypeMeals() async {
    final database = await getInstance();
    return await database.typeMealDao.findAllTypeMeals();
  }
}
