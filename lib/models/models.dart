class MenuItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String image;
  final List<String> sizes;
  final List<String> addons;

  MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.sizes = const ['Small', 'Medium', 'Large'],
    this.addons = const ['Extra Cheese', 'Spicy Sauce', 'Combo Soft Drink'],
  });
}

class CartItem {
  final MenuItem item;
  int quantity;
  String selectedSize;
  List<String> selectedAddons;

  CartItem({
    required this.item,
    this.quantity = 1,
    this.selectedSize = 'Medium',
    this.selectedAddons = const [],
  });

  double get totalPrice {
    double sizeExtra = selectedSize == 'Large' ? 5.0 : (selectedSize == 'Small' ? -2.0 : 0.0);
    return (item.price + sizeExtra + (selectedAddons.length * 2.0)) * quantity;
  }
}

class KitchenOrder {
  final int? id;
  final String itemsJson;
  final String status; // 'Pending', 'Prepared'
  final DateTime timestamp;

  KitchenOrder({
    this.id,
    required this.itemsJson,
    this.status = 'Pending',
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemsJson': itemsJson,
      'status': status,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory KitchenOrder.fromMap(Map<String, dynamic> map) {
    return KitchenOrder(
      id: map['id'],
      itemsJson: map['itemsJson'],
      status: map['status'],
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}
