import 'package:calorie_diary/model/type_meal.dart';
import 'package:floor/floor.dart';

@dao
abstract class TypeMealDao {
  @Query('SELECT * FROM type_meal')
  Future<List<TypeMeal>?> findAllTypeMeals();

  @Query('SELECT * FROM type_meal WHERE id = :id')
  Future<TypeMeal?> findTypeMealById(int id);

  @insert
  Future<int> insertTypeMeal(TypeMeal typeMeal);

  @insert
  Future<List<int>> insertTypeMeals(List<TypeMeal> typeMeal);

  @Query('delete from type_meal')
  Future<void> deleteTable();
}
