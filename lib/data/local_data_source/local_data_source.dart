import 'package:hive_ce_flutter/adapters.dart';
// import 'package:sendibad/hive_registrar.g.dart';

abstract class LocalDataSource {
  T? getValue<T>(Enum key, {dynamic defaultValue});

  Future<void> setValue<T>(Enum key, T value);

  Future<void> clear();
}

class LocalDataSourceImpl implements LocalDataSource {
  LocalDataSourceImpl(Box<dynamic> box) : _box = box;

  final Box<dynamic> _box;

  static Future<Box<dynamic>> init({List<TypeAdapter>? adapters}) async {
    await Hive.initFlutter();
     // Hive.registerAdapters();
     return Hive.openBox<dynamic>('defaultBox');
  }

  @override
  T? getValue<T>(Enum key, {dynamic defaultValue}) {
    return _box.get(key.name, defaultValue: defaultValue) as T?;
  }

  @override
  Future<void> setValue<T>(Enum key, T value) async {
    await _box.put(key.name, value);
  }

  @override
  Future<void> clear() async {
    await _box.clear();
  }
}
