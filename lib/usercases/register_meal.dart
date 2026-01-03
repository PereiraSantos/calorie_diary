import 'package:calorie_diary/database/app_database.dart';

import 'package:calorie_diary/model/type_meal.dart';

class RegisterMeal {
  List<TypeMeal> typeMeals = [
    TypeMeal(id: 1, description: 'Café'),
    TypeMeal(id: 2, description: 'Almoço'),
    TypeMeal(id: 3, description: 'Jantar'),
    TypeMeal(id: 4, description: 'Lanche'),
  ];

  Future<void> save() async {
    final database = await getInstance();

    List<TypeMeal>? typeMealsTemp = await database.typeMealDao.findAllTypeMeals() ?? [];

    if (typeMealsTemp.isEmpty) await database.typeMealDao.insertTypeMeals(typeMeals);
  }
}
