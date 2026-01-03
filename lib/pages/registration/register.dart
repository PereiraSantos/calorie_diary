import 'package:calorie_diary/controller/meal_controller.dart';
import 'package:calorie_diary/model/type_meal.dart';
import 'package:calorie_diary/usercases/observer_state_global.dart';
import 'package:flutter/material.dart';

class Register extends StatelessWidget {
  Register({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _observation = TextEditingController();
  final TextEditingController _grass = TextEditingController();
  final TextEditingController _kcal = TextEditingController();
  final MealController _mealController = MealController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20, top: 80, right: 20),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Adicionar Alimento', style: TextStyle(fontSize: 20, color: Colors.black87)),
                Padding(padding: EdgeInsets.all(10)),
                FutureBuilder(
                  future: _mealController.findAllTypeMeals(),
                  builder: (context, AsyncSnapshot<List<TypeMeal>?> snapshot) {
                    if (snapshot.hasData) {
                      _mealController.initTypeMeal(snapshot.data!);

                      return StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: snapshot.data!.map((meal) {
                            return Expanded(
                              child: ChoiceChip(
                                selectedColor: Colors.green,
                                disabledColor: Colors.grey,
                                elevation: 6,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                label: Container(
                                  width: 53,
                                  height: 30,
                                  alignment: Alignment.center,
                                  child: Text(
                                    meal.description ?? '',
                                    style: TextStyle(color: _mealController.mealSelected == meal ? Colors.white : Colors.black87, fontSize: 15),
                                  ),
                                ),
                                selected: _mealController.mealSelected == meal,
                                onSelected: (selected) => setState(() => _mealController.selectOptionMeal(selected, meal)),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }
                    return const Center(child: CircularProgressIndicator(strokeWidth: 1));
                  },
                ),
                Padding(padding: EdgeInsets.all(4)),
                TextFormField(
                  controller: _description,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: 'Nome do Alimento',
                    border: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12.0))),
                  ),
                  validator: (value) => value!.isEmpty ? 'Informe o alimento' : null,
                ),
                SizedBox(height: 16),

                TextFormField(
                  controller: _observation,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: 'Observação do Alimento',
                    border: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12.0))),
                  ),
                ),
                SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _grass,
                        decoration: InputDecoration(
                          labelText: 'Gramas (g)',
                          border: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12.0))),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) => value!.isEmpty ? 'Informe a gramas' : null,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _kcal,
                        decoration: InputDecoration(
                          labelText: 'Calorias (kcal)',
                          border: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(12.0))),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) => value!.isEmpty ? 'Informe a calorias' : null,
                      ),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(20)),
              ],
            ),
          ),
        ),
      ),
      persistentFooterButtons: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 5),
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),

                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text("VOLTAR", style: TextStyle(fontSize: 18, color: Colors.black87)),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate() && _mealController.mealSelected != null) {
                      bool result = await _mealController.register(_description.text, _observation.text, _grass.text, _kcal.text);

                      if (result) {
                        // ignore: use_build_context_synchronously
                        Navigator.of(context).pop();
                        ObserverStateGlobal().listFoodState.update();
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.green[700],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text("ADICIONAR", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
