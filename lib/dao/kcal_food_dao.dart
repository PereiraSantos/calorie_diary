import 'package:calorie_diary/model/kcal_food.dart';
import 'package:floor/floor.dart';

@dao
abstract class KcalFoodDao {
  @Query('SELECT * FROM kcal_food')
  Future<List<KcalFood>> findAllKcalFoods();

  @Query('SELECT * FROM kcal_food WHERE id = 1')
  Future<KcalFood?> findKcalFoodById();

  @Query('update kcal_food set value = :value WHERE id = 1')
  Future<void> updateKcalFoodById(int value);

  @insert
  Future<int> insertKcalFood(KcalFood kcalFood);
}
