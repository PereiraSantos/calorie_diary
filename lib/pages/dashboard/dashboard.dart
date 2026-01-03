import 'package:calorie_diary/model/food.dart';
import 'package:calorie_diary/model/kcal_food.dart';
import 'package:calorie_diary/pages/config/config.dart';
import 'package:calorie_diary/pages/list/list_meal.dart';
import 'package:calorie_diary/pages/registration/register.dart';
import 'package:calorie_diary/usercases/kcal_food_save.dart';
import 'package:calorie_diary/usercases/observer_state_global.dart';
import 'package:calorie_diary/usercases/register_meal.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Dashboard extends StatelessWidget {
  Dashboard({super.key}) {
    init();
  }

  final _formKeyKcal = GlobalKey<FormState>();
  final TextEditingController _kcal = TextEditingController();
  bool registerKcal = false;

  init() async {
    KcalFood? kcalFood = await KcalFoodSave().getKcalFood();
    if (kcalFood != null) {
      _kcal.text = kcalFood.value.toString();
      registerKcal = false;
    } else {
      registerKcal = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Diário de calorias",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            Text("Controle suas calorias diárias", style: TextStyle(fontSize: 15, color: Colors.green)),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            color: Colors.green,
            onPressed: () async {
              await RegisterMeal().save();
              // ignore: use_build_context_synchronously
              Navigator.of(context).push(MaterialPageRoute<Food>(builder: (context) => Register()));
            },
            icon: Padding(padding: const EdgeInsets.only(right: 10), child: Icon(Icons.fastfood)),
          ),
          IconButton(
            color: Colors.grey,
            onPressed: () async {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => Config()));
            },
            icon: Padding(padding: const EdgeInsets.only(right: 10), child: Icon(Icons.settings)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Card(
                elevation: 8,
                margin: EdgeInsets.all(8),
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 0, top: 10, right: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CircleAvatar(
                              backgroundColor: Colors.green,
                              child: Icon(Icons.local_fire_department, color: Colors.white),
                            ),
                          ),
                          Expanded(
                            flex: 4,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Calorias Hoje', style: TextStyle(fontSize: 18, color: Colors.grey)),
                                    Text('Meta', style: TextStyle(fontSize: 18, color: Colors.grey)),
                                  ],
                                ),
                                ListenableBuilder(
                                  listenable: ObserverStateGlobal().kcalTotal,
                                  builder: (context, child) {
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('${ObserverStateGlobal().kcalTotal.totalKcal}', style: TextStyle(fontSize: 20, color: Colors.black87)),
                                        Text('${ObserverStateGlobal().kcalTotal.kcal} Kcal', style: TextStyle(fontSize: 20, color: Colors.black87)),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(padding: EdgeInsets.all(10)),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15),
                      child: ListenableBuilder(
                        listenable: ObserverStateGlobal().kcalTotal,
                        builder: (context, child) {
                          int total = 0;
                          bool isLimit = false;

                          if (ObserverStateGlobal().kcalTotal.totalKcal != 0 && ObserverStateGlobal().kcalTotal.kcal != 0) {
                            total = (ObserverStateGlobal().kcalTotal.totalKcal * 100 / ObserverStateGlobal().kcalTotal.kcal).toInt();
                            if (total > 100) total = 100;
                          }

                          int result = (ObserverStateGlobal().kcalTotal.kcal - ObserverStateGlobal().kcalTotal.totalKcal).toInt();

                          String kcal = result.toString();

                          if (result < 0) {
                            kcal = '+$result';
                            kcal = kcal.replaceAll('-', '');
                            isLimit = true;
                          }

                          return Column(
                            children: [
                              LinearProgressIndicator(
                                minHeight: 10,
                                value: total / 100,
                                backgroundColor: Color.fromARGB(255, 235, 234, 234),
                                color: isLimit ? Colors.red : Colors.green,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10, bottom: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                  children: [
                                    Expanded(
                                      child: Text('$total% consumido', style: TextStyle(fontSize: 18, color: Colors.grey)),
                                    ),
                                    Expanded(
                                      child: Container(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          '$kcal kcal restantes',
                                          style: TextStyle(fontSize: 18, color: isLimit ? Colors.red : Colors.green),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) => Card(
                  elevation: 8,
                  color: registerKcal ? Colors.white : Color.fromARGB(255, 235, 234, 234),
                  margin: EdgeInsets.all(8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  child: Visibility(
                    visible: registerKcal,
                    replacement: GestureDetector(
                      onTap: () => setState(() => registerKcal = !registerKcal),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 0, top: 15, right: 10, bottom: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Icon(Icons.settings, color: Colors.green)),
                            Expanded(flex: 4, child: Text('Meta Diária', style: TextStyle(fontSize: 18))),
                            Expanded(
                              flex: 4,
                              child: ListenableBuilder(
                                listenable: ObserverStateGlobal().kcalTotal,
                                builder: (context, child) {
                                  return Container(
                                    alignment: Alignment.centerRight,
                                    child: Text('${ObserverStateGlobal().kcalTotal.kcal} kcal', style: TextStyle(fontSize: 18, color: Colors.green)),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Defina sua meta diária de calorias', style: TextStyle(fontSize: 18, color: Colors.grey)),
                                Padding(padding: EdgeInsets.all(4)),
                                Form(
                                  key: _formKeyKcal,
                                  child: TextFormField(
                                    controller: _kcal,
                                    decoration: InputDecoration(border: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12.0)))),
                                    validator: (value) => value!.isEmpty ? 'Informe a calorias' : null,
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 28),
                              child: GestureDetector(
                                onTap: () async {
                                  if (_formKeyKcal.currentState!.validate()) {
                                    await KcalFoodSave().save(int.parse(_kcal.text));
                                    setState(() => registerKcal = !registerKcal);
                                  }
                                },
                                child: Container(
                                  margin: EdgeInsets.only(left: 8, right: 8),
                                  height: 55,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(15)),
                                  child: Icon(Icons.check, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              ListMeal(),
            ],
          ),
        ),
      ),
    );
  }
}
