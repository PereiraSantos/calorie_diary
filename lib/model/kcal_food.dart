import 'package:floor/floor.dart';

@Entity(tableName: 'kcal_food')
class KcalFood {
  @PrimaryKey(autoGenerate: true)
  @ColumnInfo(name: 'id')
  int id;

  @ColumnInfo(name: 'value')
  int? value;

  KcalFood({this.id = 1, this.value});
}
