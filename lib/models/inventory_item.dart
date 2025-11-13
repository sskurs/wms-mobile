/// Inventory Item model
class InventoryItem {
  final String id;
  final String sku;
  final String name;
  final String description;
  final int quantity;
  final int reorderLevel;
  final String unit;
  final double price;
  final String location;
  final DateTime lastUpdated;

  InventoryItem({
    required this.id,
    required this.sku,
    required this.name,
    required this.description,
    required this.quantity,
    required this.reorderLevel,
    required this.unit,
    required this.price,
    required this.location,
    required this.lastUpdated,
  });

  factory InventoryItem.fromJson(Map<String, dynamic> json) {
    return InventoryItem(
      id: json['id'] ?? '',
      sku: json['sku'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      quantity: json['quantity'] ?? 0,
      reorderLevel: json['reorderLevel'] ?? 10,
      unit: json['unit'] ?? 'pcs',
      price: (json['price'] ?? 0).toDouble(),
      location: json['location'] ?? '',
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.parse(json['lastUpdated'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'name': name,
      'description': description,
      'quantity': quantity,
      'reorderLevel': reorderLevel,
      'unit': unit,
      'price': price,
      'location': location,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  bool get needsReorder => quantity <= reorderLevel;

  InventoryItem copyWith({
    String? id,
    String? sku,
    String? name,
    String? description,
    int? quantity,
    int? reorderLevel,
    String? unit,
    double? price,
    String? location,
    DateTime? lastUpdated,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      reorderLevel: reorderLevel ?? this.reorderLevel,
      unit: unit ?? this.unit,
      price: price ?? this.price,
      location: location ?? this.location,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
