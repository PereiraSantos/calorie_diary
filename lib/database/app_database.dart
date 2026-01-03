import 'package:calorie_diary/dao/food_dao.dart';
import 'package:calorie_diary/dao/kcal_food_dao.dart';
import 'package:calorie_diary/dao/type_meal_dao.dart';
import 'package:calorie_diary/model/food.dart';
import 'package:calorie_diary/model/kcal_food.dart';
import 'package:calorie_diary/model/type_meal.dart';
import 'package:floor/floor.dart';

// ignore: depend_on_referenced_packages
import 'package:sqflite/sqflite.dart' as sqflite;
import 'dart:async';

part 'app_database.g.dart';

@Database(version: 1, entities: [TypeMeal, Food, KcalFood])
abstract class AppDatabase extends FloorDatabase {
  FoodDao get foodDao;
  TypeMealDao get typeMealDao;
  KcalFoodDao get kcalFoodDao;
}

Future<AppDatabase> getInstance() async {
  return await $FloorAppDatabase.databaseBuilder('app_database.db').build();
}
