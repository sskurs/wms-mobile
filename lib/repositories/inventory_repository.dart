import 'package:wms_mobile/models/inventory_item.dart';
import 'package:wms_mobile/models/api_response.dart';
import 'package:wms_mobile/services/http_service.dart';

/// Inventory Repository for handling inventory API calls
class InventoryRepository {
  final HttpService _httpService = HttpService();

  /// Get all inventory items
  Future<ApiResponse<List<InventoryItem>>> getItems({
    int page = 1,
    int pageSize = 20,
    String? searchQuery,
  }) async {
    try {
      final response = await _httpService.get(
        '/inventory/items',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (searchQuery != null) 'search': searchQuery,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as List;
        final items = data.map((e) => InventoryItem.fromJson(e)).toList();
        return ApiResponse.success(
          data: items,
          message: 'Items fetched',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to fetch items',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Items fetch error: $e',
      );
    }
  }

  /// Get single inventory item
  Future<ApiResponse<InventoryItem>> getItem(String id) async {
    try {
      final response = await _httpService.get('/inventory/items/$id');

      if (response.statusCode == 200) {
        final item = InventoryItem.fromJson(response.data);
        return ApiResponse.success(
          data: item,
          message: 'Item fetched',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to fetch item',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Item fetch error: $e',
      );
    }
  }

  /// Create new inventory item
  Future<ApiResponse<InventoryItem>> createItem(InventoryItem item) async {
    try {
      final response = await _httpService.post(
        '/inventory/items',
        data: item.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final createdItem = InventoryItem.fromJson(response.data);
        return ApiResponse.success(
          data: createdItem,
          message: 'Item created',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to create item',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Item creation error: $e',
      );
    }
  }

  /// Update inventory item
  Future<ApiResponse<InventoryItem>> updateItem(InventoryItem item) async {
    try {
      final response = await _httpService.put(
        '/inventory/items/${item.id}',
        data: item.toJson(),
      );

      if (response.statusCode == 200) {
        final updatedItem = InventoryItem.fromJson(response.data);
        return ApiResponse.success(
          data: updatedItem,
          message: 'Item updated',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to update item',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Item update error: $e',
      );
    }
  }

  /// Delete inventory item
  Future<ApiResponse<void>> deleteItem(String id) async {
    try {
      final response = await _httpService.delete('/inventory/items/$id');

      if (response.statusCode == 200) {
        return ApiResponse.success(
          data: null,
          message: 'Item deleted',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to delete item',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Item deletion error: $e',
      );
    }
  }

  /// Update item quantity
  Future<ApiResponse<InventoryItem>> updateQuantity(
    String id,
    int quantity,
  ) async {
    try {
      final response = await _httpService.patch(
        '/inventory/items/$id/quantity',
        data: {'quantity': quantity},
      );

      if (response.statusCode == 200) {
        final updatedItem = InventoryItem.fromJson(response.data);
        return ApiResponse.success(
          data: updatedItem,
          message: 'Quantity updated',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to update quantity',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Quantity update error: $e',
      );
    }
  }
}
