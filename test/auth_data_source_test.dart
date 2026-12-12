import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:market/data/local_data_source/auth_data_source.dart';
import 'package:market/data/local_data_source/local_data_source.dart';
import 'package:market/data/local_data_source/locale_data_keys.dart';

class _FakeLocalDataSource implements LocalDataSource {
  final Map<String, dynamic> store = {};

  @override
  T? getValue<T>(Enum key, {dynamic defaultValue}) {
    return store[key.name] as T? ?? defaultValue as T?;
  }

  @override
  Future<void> setValue<T>(Enum key, T value) async {
    store[key.name] = value;
  }

  @override
  Future<void> clear() async => store.clear();
}

void main() {
  late _FakeLocalDataSource storage;

  setUp(() {
    storage = _FakeLocalDataSource();
    GetIt.instance.registerSingleton<LocalDataSource>(storage);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  test('error response without data throws the server message, not a crash',
      () async {
    final auth = AuthUtils();

    await expectLater(
      auth.saveUserData({'success': false, 'message': 'Account not found'}),
      throwsA(
        isA<FormatException>().having(
          (e) => e.message,
          'message',
          'Account not found',
        ),
      ),
    );
    expect(storage.store.containsKey(LocaleDataKeys.user.name), isFalse);
  });

  test('null data throws FormatException instead of NoSuchMethodError',
      () async {
    final auth = AuthUtils();

    await expectLater(
      auth.saveUserData({'data': null}),
      throwsA(isA<FormatException>()),
    );
    await expectLater(auth.saveUserData(null), throwsA(isA<FormatException>()));
    await expectLater(
      auth.saveUserData('not a map'),
      throwsA(isA<FormatException>()),
    );
  });

  test('wrapped user with token is saved', () async {
    final auth = AuthUtils();

    await auth.saveUserData({
      'success': true,
      'data': {'id': 7, 'api_token': 'tok-7'},
    });

    final user = storage.store[LocaleDataKeys.user.name] as Map;
    expect(user['id'], 7);
    expect(storage.store[LocaleDataKeys.token.name], 'tok-7');
  });

  test('flat user at top level is saved', () async {
    final auth = AuthUtils();

    await auth.saveUserData({'id': 9, 'api_token': 'tok-9'});

    expect(storage.store[LocaleDataKeys.token.name], 'tok-9');
  });

  test('user without token keeps the previously saved token out of the way',
      () async {
    final auth = AuthUtils();

    await auth.saveUserData({
      'data': {'id': 3},
    });

    final user = storage.store[LocaleDataKeys.user.name] as Map;
    expect(user['id'], 3);
    expect(storage.store.containsKey(LocaleDataKeys.token.name), isFalse);
  });
}
