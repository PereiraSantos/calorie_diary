// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  FoodDao? _foodDaoInstance;

  TypeMealDao? _typeMealDaoInstance;

  KcalFoodDao? _kcalFoodDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `type_meal` (`id` INTEGER, `description` TEXT, PRIMARY KEY (`id`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `food` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `description` TEXT, `observation` TEXT, `grass` INTEGER NOT NULL, `kcal` INTEGER NOT NULL, `id_type_meal` INTEGER, `selected` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `kcal_food` (`id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `value` INTEGER)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  FoodDao get foodDao {
    return _foodDaoInstance ??= _$FoodDao(database, changeListener);
  }

  @override
  TypeMealDao get typeMealDao {
    return _typeMealDaoInstance ??= _$TypeMealDao(database, changeListener);
  }

  @override
  KcalFoodDao get kcalFoodDao {
    return _kcalFoodDaoInstance ??= _$KcalFoodDao(database, changeListener);
  }
}

class _$FoodDao extends FoodDao {
  _$FoodDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _foodInsertionAdapter = InsertionAdapter(
            database,
            'food',
            (Food item) => <String, Object?>{
                  'id': item.id,
                  'description': item.description,
                  'observation': item.observation,
                  'grass': item.grass,
                  'kcal': item.kcal,
                  'id_type_meal': item.idTypeMeal,
                  'selected': item.selected ? 1 : 0
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Food> _foodInsertionAdapter;

  @override
  Future<List<Food>> findAllFoods() async {
    return _queryAdapter.queryList('SELECT * FROM food',
        mapper: (Map<String, Object?> row) => Food(
            id: row['id'] as int?,
            description: row['description'] as String?,
            observation: row['observation'] as String?,
            grass: row['grass'] as int,
            kcal: row['kcal'] as int,
            idTypeMeal: row['id_type_meal'] as int?,
            selected: (row['selected'] as int) != 0));
  }

  @override
  Future<Food?> findFoodById(int id) async {
    return _queryAdapter.query('SELECT * FROM food WHERE id = ?1',
        mapper: (Map<String, Object?> row) => Food(
            id: row['id'] as int?,
            description: row['description'] as String?,
            observation: row['observation'] as String?,
            grass: row['grass'] as int,
            kcal: row['kcal'] as int,
            idTypeMeal: row['id_type_meal'] as int?,
            selected: (row['selected'] as int) != 0),
        arguments: [id]);
  }

  @override
  Future<List<Food>?> findFoodByidTypeMeal(int idTypeMeal) async {
    return _queryAdapter.queryList('SELECT * FROM food WHERE id_type_meal = ?1',
        mapper: (Map<String, Object?> row) => Food(
            id: row['id'] as int?,
            description: row['description'] as String?,
            observation: row['observation'] as String?,
            grass: row['grass'] as int,
            kcal: row['kcal'] as int,
            idTypeMeal: row['id_type_meal'] as int?,
            selected: (row['selected'] as int) != 0),
        arguments: [idTypeMeal]);
  }

  @override
  Future<void> deleteTable() async {
    await _queryAdapter.queryNoReturn('delete from food');
  }

  @override
  Future<void> deleteById(int id) async {
    await _queryAdapter
        .queryNoReturn('delete from food where id = ?1', arguments: [id]);
  }

  @override
  Future<void> updateById(
    int id,
    bool selected,
  ) async {
    await _queryAdapter.queryNoReturn(
        'update food set selected = ?2 where id = ?1',
        arguments: [id, selected ? 1 : 0]);
  }

  @override
  Future<int> insertFood(Food food) {
    return _foodInsertionAdapter.insertAndReturnId(
        food, OnConflictStrategy.abort);
  }
}

class _$TypeMealDao extends TypeMealDao {
  _$TypeMealDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _typeMealInsertionAdapter = InsertionAdapter(
            database,
            'type_meal',
            (TypeMeal item) => <String, Object?>{
                  'id': item.id,
                  'description': item.description
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<TypeMeal> _typeMealInsertionAdapter;

  @override
  Future<List<TypeMeal>?> findAllTypeMeals() async {
    return _queryAdapter.queryList('SELECT * FROM type_meal',
        mapper: (Map<String, Object?> row) => TypeMeal(
            id: row['id'] as int?, description: row['description'] as String?));
  }

  @override
  Future<TypeMeal?> findTypeMealById(int id) async {
    return _queryAdapter.query('SELECT * FROM type_meal WHERE id = ?1',
        mapper: (Map<String, Object?> row) => TypeMeal(
            id: row['id'] as int?, description: row['description'] as String?),
        arguments: [id]);
  }

  @override
  Future<void> deleteTable() async {
    await _queryAdapter.queryNoReturn('delete from type_meal');
  }

  @override
  Future<int> insertTypeMeal(TypeMeal typeMeal) {
    return _typeMealInsertionAdapter.insertAndReturnId(
        typeMeal, OnConflictStrategy.abort);
  }

  @override
  Future<List<int>> insertTypeMeals(List<TypeMeal> typeMeal) {
    return _typeMealInsertionAdapter.insertListAndReturnIds(
        typeMeal, OnConflictStrategy.abort);
  }
}

class _$KcalFoodDao extends KcalFoodDao {
  _$KcalFoodDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _kcalFoodInsertionAdapter = InsertionAdapter(
            database,
            'kcal_food',
            (KcalFood item) =>
                <String, Object?>{'id': item.id, 'value': item.value});

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<KcalFood> _kcalFoodInsertionAdapter;

  @override
  Future<List<KcalFood>> findAllKcalFoods() async {
    return _queryAdapter.queryList('SELECT * FROM kcal_food',
        mapper: (Map<String, Object?> row) =>
            KcalFood(id: row['id'] as int, value: row['value'] as int?));
  }

  @override
  Future<KcalFood?> findKcalFoodById() async {
    return _queryAdapter.query('SELECT * FROM kcal_food WHERE id = 1',
        mapper: (Map<String, Object?> row) =>
            KcalFood(id: row['id'] as int, value: row['value'] as int?));
  }

  @override
  Future<void> updateKcalFoodById(int value) async {
    await _queryAdapter.queryNoReturn(
        'update kcal_food set value = ?1 WHERE id = 1',
        arguments: [value]);
  }

  @override
  Future<int> insertKcalFood(KcalFood kcalFood) {
    return _kcalFoodInsertionAdapter.insertAndReturnId(
        kcalFood, OnConflictStrategy.abort);
  }
}
