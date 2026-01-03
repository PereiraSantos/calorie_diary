import 'package:calorie_diary/model/food.dart';
import 'package:floor/floor.dart';

@dao
abstract class FoodDao {
  @Query('SELECT * FROM food')
  Future<List<Food>> findAllFoods();

  @Query('SELECT * FROM food WHERE id = :id')
  Future<Food?> findFoodById(int id);

  @Query('SELECT * FROM food WHERE id_type_meal = :idTypeMeal')
  Future<List<Food>?> findFoodByidTypeMeal(int idTypeMeal);

  @insert
  Future<int> insertFood(Food food);

  @Query('delete from food')
  Future<void> deleteTable();

  @Query('delete from food where id = :id')
  Future<void> deleteById(int id);

  @Query('update food set selected = :selected where id = :id')
  Future<void> updateById(int id, bool selected);
}
