import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:wms_mobile/constants/app_constants.dart';

/// Local Storage Service using Hive
class StorageService {
  static final StorageService _instance = StorageService._internal();
  final Logger _logger = Logger();

  late Box<dynamic> _userBox;
  late Box<dynamic> _inventoryBox;
  late Box<dynamic> _ordersBox;
  late Box<dynamic> _cacheBox;

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  /// Initialize Hive and open boxes
  Future<void> initialize() async {
    await Hive.initFlutter();
    
    _userBox = await Hive.openBox(AppConstants.userBoxName);
    _inventoryBox = await Hive.openBox(AppConstants.inventoryBoxName);
    _ordersBox = await Hive.openBox(AppConstants.ordersBoxName);
    _cacheBox = await Hive.openBox(AppConstants.cacheBoxName);
    
    _logger.i('Storage Service Initialized');
  }

  /// Save user data
  Future<void> saveUser(String key, dynamic data) async {
    await _userBox.put(key, data);
  }

  /// Get user data
  dynamic getUser(String key) {
    return _userBox.get(key);
  }

  /// Clear user data
  Future<void> clearUser(String key) async {
    await _userBox.delete(key);
  }

  /// Save inventory data
  Future<void> saveInventory(String key, dynamic data) async {
    await _inventoryBox.put(key, data);
  }

  /// Get inventory data
  dynamic getInventory(String key) {
    return _inventoryBox.get(key);
  }

  /// Clear inventory data
  Future<void> clearInventory(String key) async {
    await _inventoryBox.delete(key);
  }

  /// Save order data
  Future<void> saveOrder(String key, dynamic data) async {
    await _ordersBox.put(key, data);
  }

  /// Get order data
  dynamic getOrder(String key) {
    return _ordersBox.get(key);
  }

  /// Clear order data
  Future<void> clearOrder(String key) async {
    await _ordersBox.delete(key);
  }

  /// Save cache data
  Future<void> saveCache(String key, dynamic data) async {
    await _cacheBox.put(key, data);
  }

  /// Get cache data
  dynamic getCache(String key) {
    return _cacheBox.get(key);
  }

  /// Clear all cache
  Future<void> clearAllCache() async {
    await _cacheBox.clear();
  }

  /// Clear all data
  Future<void> clearAll() async {
    await _userBox.clear();
    await _inventoryBox.clear();
    await _ordersBox.clear();
    await _cacheBox.clear();
  }
}
