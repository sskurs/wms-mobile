import 'package:flutter/material.dart';
import 'package:wms_mobile/services/http_service.dart';

/// Model for dashboard data
class DashboardData {
  final int totalItems;
  final int lowStockItems;
  final int totalOrders;
  final int pendingOrders;
  final List<ActivityLog> recentActivity;

  DashboardData({
    required this.totalItems,
    required this.lowStockItems,
    required this.totalOrders,
    required this.pendingOrders,
    required this.recentActivity,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalItems: json['totalItems'] ?? 0,
      lowStockItems: json['lowStockItems'] ?? 0,
      totalOrders: json['totalOrders'] ?? 0,
      pendingOrders: json['pendingOrders'] ?? 0,
      recentActivity: (json['recentActivity'] as List?)
          ?.map((item) => ActivityLog.fromJson(item))
          .toList() ?? [],
    );
  }
}

/// Model for activity log entries
class ActivityLog {
  final String id;
  final String action;
  final String description;
  final DateTime timestamp;
  final String? userId;

  ActivityLog({
    required this.id,
    required this.action,
    required this.description,
    required this.timestamp,
    this.userId,
  });

  factory ActivityLog.fromJson(Map<String, dynamic> json) {
    return ActivityLog(
      id: json['id'] ?? '',
      action: json['action'] ?? '',
      description: json['description'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      userId: json['userId'],
    );
  }
}

/// Provider for dashboard state management
class DashboardProvider extends ChangeNotifier {
  final HttpService _httpService = HttpService();

  DashboardData? _data;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  DashboardData? get data => _data;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasData => _data != null;

  /// Fetch dashboard data from API
  Future<bool> fetchDashboardData() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Try to fetch from /dashboard endpoint
      // If it doesn't exist, use mock data for now
      try {
        final response = await _httpService.get('/dashboard').timeout(
          Duration(seconds: 10),
          onTimeout: () => throw Exception('Dashboard request timed out'),
        );

        if (response.statusCode == 200) {
          _data = DashboardData.fromJson(response.data);
          _isLoading = false;
          notifyListeners();
          return true;
        } else {
          throw Exception('Failed to fetch dashboard: ${response.statusCode}');
        }
      } catch (e) {
        // If API doesn't have /dashboard endpoint, use mock data
        _data = _getMockDashboardData();
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      _errorMessage = 'Failed to load dashboard: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Get mock dashboard data (for development/testing)
  DashboardData _getMockDashboardData() {
    return DashboardData(
      totalItems: 245,
      lowStockItems: 12,
      totalOrders: 89,
      pendingOrders: 7,
      recentActivity: [
        ActivityLog(
          id: '1',
          action: 'STOCK_UPDATE',
          description: 'Updated inventory for SKU-001',
          timestamp: DateTime.now().subtract(Duration(hours: 2)),
          userId: 'user123',
        ),
        ActivityLog(
          id: '2',
          action: 'ORDER_CREATED',
          description: 'New order ORD-12345 created',
          timestamp: DateTime.now().subtract(Duration(hours: 4)),
          userId: 'user456',
        ),
        ActivityLog(
          id: '3',
          action: 'ORDER_SHIPPED',
          description: 'Order ORD-12344 shipped',
          timestamp: DateTime.now().subtract(Duration(hours: 6)),
          userId: 'user789',
        ),
        ActivityLog(
          id: '4',
          action: 'ITEM_ADDED',
          description: 'New item SKU-999 added to inventory',
          timestamp: DateTime.now().subtract(Duration(hours: 8)),
          userId: 'user123',
        ),
        ActivityLog(
          id: '5',
          action: 'STOCK_WARNING',
          description: 'Low stock alert for SKU-045',
          timestamp: DateTime.now().subtract(Duration(hours: 12)),
          userId: 'system',
        ),
      ],
    );
  }

  /// Refresh dashboard data
  Future<bool> refreshDashboard() async {
    return fetchDashboardData();
  }
}
