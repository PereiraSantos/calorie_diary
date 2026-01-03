import 'package:calorie_diary/database/app_database.dart';
import 'package:calorie_diary/model/food.dart';
import 'package:flutter/material.dart';

class ListFoodState with ChangeNotifier {
  double totalKcal = 0;
  int percetTotalKcal = 0;

  void update() {
    notifyListeners();
  }

  Future<void> delete(int id) async {
    final database = await getInstance();
    await database.foodDao.deleteById(id);
    notifyListeners();
  }

  Future<void> updateSelect(int id, bool selected) async {
    final database = await getInstance();
    await database.foodDao.updateById(id, selected);
    notifyListeners();
  }

  Future<void> uncheckAll() async {
    final database = await getInstance();
    List<Food> foods = await database.foodDao.findAllFoods();

    for (Food food in foods) {
      await database.foodDao.updateById(food.id!, false);
    }

    notifyListeners();
  }
}
