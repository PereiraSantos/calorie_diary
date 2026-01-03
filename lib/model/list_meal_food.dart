import 'package:calorie_diary/model/food.dart';
import 'package:calorie_diary/model/type_meal.dart';

class MealFood {
  TypeMeal typeMeal;
  List<Food> foods = [];
  int kcal;
  MealFood(this.typeMeal, this.foods, this.kcal);
}
