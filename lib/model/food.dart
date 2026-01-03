import 'package:floor/floor.dart';

@Entity(tableName: 'food')
class Food {
  @PrimaryKey(autoGenerate: true)
  @ColumnInfo(name: 'id')
  int? id;

  @ColumnInfo(name: 'description')
  String? description;

  @ColumnInfo(name: 'observation')
  String? observation;

  @ColumnInfo(name: 'grass')
  int grass;

  @ColumnInfo(name: 'kcal')
  int kcal;

  @ColumnInfo(name: 'id_type_meal')
  int? idTypeMeal;

  @ColumnInfo(name: 'selected')
  bool selected;

  Food({this.id, this.description, this.observation, this.grass = 0, this.kcal = 0, this.idTypeMeal, this.selected = false});
}
