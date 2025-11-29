import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// 本地存储服务类
/// 使用 SharedPreferences 存储简单的键值对数据
class StorageService {
  static final StorageService _instance = StorageService._internal();
  SharedPreferences? _prefs;

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  /// 初始化 SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// 保存字符串
  Future<bool> setString(String key, String value) async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.setString(key, value);
  }

  /// 获取字符串
  String? getString(String key) {
    final prefs = _prefs;
    if (prefs == null) return null;
    return prefs.getString(key);
  }

  /// 保存整数
  Future<bool> setInt(String key, int value) async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.setInt(key, value);
  }

  /// 获取整数
  int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  /// 保存布尔值
  Future<bool> setBool(String key, bool value) async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.setBool(key, value);
  }

  /// 获取布尔值
  bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  /// 保存 JSON 对象
  Future<bool> setJson(String key, Map<String, dynamic> value) async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.setString(key, jsonEncode(value));
  }

  /// 获取 JSON 对象
  Map<String, dynamic>? getJson(String key) {
    final prefs = _prefs;
    if (prefs == null) return null;

    final str = prefs.getString(key);
    if (str == null) return null;

    try {
      return jsonDecode(str) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// 保存字符串列表
  Future<bool> setStringList(String key, List<String> value) async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.setStringList(key, value);
  }

  /// 获取字符串列表
  List<String>? getStringList(String key) {
    return _prefs?.getStringList(key);
  }

  /// 删除指定键
  Future<bool> remove(String key) async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.remove(key);
  }

  /// 清空所有数据
  Future<bool> clear() async {
    final prefs = _prefs;
    if (prefs == null) return false;
    return await prefs.clear();
  }

  /// 检查键是否存在
  bool containsKey(String key) {
    return _prefs?.containsKey(key) ?? false;
  }

  // 常用的键名常量
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyThemeMode = 'theme_mode';
  static const String keyFirstLaunch = 'first_launch';
  static const String keyLastChallengeDate = 'last_challenge_date';
  static const String keyNotificationEnabled = 'notification_enabled';
}
