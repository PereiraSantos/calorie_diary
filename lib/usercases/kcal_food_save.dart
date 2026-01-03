import 'package:calorie_diary/database/app_database.dart';
import 'package:calorie_diary/model/kcal_food.dart';
import 'package:calorie_diary/usercases/observer_state_global.dart';

class KcalFoodSave {
  Future<void> save(int value) async {
    final database = await getInstance();

    KcalFood? kcalFood = await database.kcalFoodDao.findKcalFoodById();

    kcalFood != null ? await database.kcalFoodDao.updateKcalFoodById(value) : await database.kcalFoodDao.insertKcalFood(KcalFood(value: value));

    ObserverStateGlobal().kcalTotal.updateKcal(value);
  }

  Future<KcalFood?> getKcalFood() async {
    final database = await getInstance();
    return await database.kcalFoodDao.findKcalFoodById();
  }
}
