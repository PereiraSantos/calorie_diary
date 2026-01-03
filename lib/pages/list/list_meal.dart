import 'package:calorie_diary/model/food.dart';
import 'package:calorie_diary/model/list_meal_food.dart';
import 'package:calorie_diary/usercases/find_meal.dart';
import 'package:calorie_diary/usercases/observer_state_global.dart';

import 'package:flutter/material.dart';

class ListMeal extends StatelessWidget {
  const ListMeal({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ObserverStateGlobal().listFoodState,
      builder: (context, child) {
        return FutureBuilder(
          future: FindMeal().findAllFoods(),
          builder: (context, AsyncSnapshot<List<MealFood>?> snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 8, top: 2, bottom: 2, right: 8),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${snapshot.data![index].typeMeal.description}', style: TextStyle(fontSize: 18, color: Colors.black87)),
                              Text('${snapshot.data![index].kcal} kcal', style: TextStyle(fontSize: 18, color: Colors.grey)),
                            ],
                          ),
                        ),
                        ListView.builder(
                          itemCount: snapshot.data![index].foods.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, j) {
                            Food food = snapshot.data![index].foods[j];
                            return Card(
                              elevation: 8,
                              color: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: Checkbox(
                                      value: food.selected,
                                      shape: const CircleBorder(),
                                      activeColor: const Color.fromARGB(115, 76, 175, 79),
                                      side: const BorderSide(color: Colors.green),
                                      onChanged: (value) => ObserverStateGlobal().listFoodState.updateSelect(food.id!, value ?? false),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "${food.description}",
                                          style: TextStyle(
                                            decoration: (food.selected) ? TextDecoration.lineThrough : null,
                                            color: (food.selected) ? Colors.grey : Colors.black87,
                                            fontSize: 17,
                                          ),
                                        ),
                                        Offstage(
                                          offstage: (food.observation == null || food.observation == ''),
                                          child: Text("${food.observation}", style: TextStyle(fontSize: 17, color: Colors.grey)),
                                        ),
                                        Text("${food.grass}g", style: TextStyle(fontSize: 17, color: Colors.grey)),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text('${food.kcal} kcal', style: TextStyle(color: (food.selected) ? Colors.grey : Colors.black87, fontSize: 17)),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => ObserverStateGlobal().listFoodState.delete(food.id!),
                                      child: Icon(Icons.delete_outlined, color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: CircularProgressIndicator(strokeWidth: 1));
          },
        );
      },
    );
  }
}
