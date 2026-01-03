import 'package:calorie_diary/usercases/kcal_total.dart';
import 'package:calorie_diary/usercases/list_food_state.dart';

class ObserverStateGlobal {
  static final ObserverStateGlobal _observerStateGlobal = ObserverStateGlobal._internal();

  factory ObserverStateGlobal() {
    return _observerStateGlobal;
  }

  ObserverStateGlobal._internal();

  ListFoodState listFoodState = ListFoodState();
  KcalTotal kcalTotal = KcalTotal();
}
