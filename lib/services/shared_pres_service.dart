import 'package:shared_preferences/shared_preferences.dart';
import 'package:wastemonie_mobile_app_v2/core/error_handler.dart/local_storage_error_handler.dart';

abstract class AbstractSharedPrefsService {
  Future<void> clearData();
  Future<void> delete(String key);
  Future<bool?> getBool(String key);
  Future<String?> getString(String key);
  Future<List<String>?> getStringList(String key);
  Future<bool> setBool(String key, bool value);
  Future<bool> setString(String key, String value);
  Future<bool> setStringList(String key, List<String> value);
  Future<bool> exists(String key);
}

class SharedPrefsService implements AbstractSharedPrefsService {
  @override
  Future<bool> exists(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return sharedPreferences.containsKey(key);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<void> clearData() async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      sharedPreferences.clear();
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      sharedPreferences.remove(key);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<bool?> getBool(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return sharedPreferences.getBool(key);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<String?> getString(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return sharedPreferences.getString(key);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<List<String>?> getStringList(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return sharedPreferences.getStringList(key);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<bool> setBool(String key, bool value) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return await sharedPreferences.setBool(key, value);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<bool> setString(String key, String value) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return await sharedPreferences.setString(key, value);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }

  @override
  Future<bool> setStringList(String key, List<String> value) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      return await sharedPreferences.setStringList(key, value);
    } catch (e, s) {
      throw LocalStorageErrorHandler.handleException(e, s);
    }
  }
}
