import 'package:floor/floor.dart';

@Entity(tableName: 'type_meal')
class TypeMeal {
  @PrimaryKey(autoGenerate: false)
  @ColumnInfo(name: 'id')
  int? id;

  @ColumnInfo(name: 'description')
  String? description;

  TypeMeal({this.id, this.description});
}
