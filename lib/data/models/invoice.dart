class Invoice {
  final String id;
  final String type; // 'delivery', 'takeaway', 'dinein'
  final int? tableNumber;
  final String? customerName;
  final String? waiterName;
  final List<InvoiceItem> items;
  final double total;
  final DateTime createdAt;

  Invoice({
    required this.id,
    required this.type,
    this.tableNumber,
    this.customerName,
    this.waiterName,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'],
      type: json['type'],
      tableNumber: json['tableNumber'],
      customerName: json['customerName'],
      waiterName: json['waiterName'],
      items: (json['items'] as List).map((i) => InvoiceItem.fromJson(i)).toList(),
      total: json['total'].toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'tableNumber': tableNumber,
      'customerName': customerName,
      'waiterName': waiterName,
      'items': items.map((item) => item.toJson()).toList(),
      'total': total,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class InvoiceItem {
  final String productId;
  final String name;
  final double price;
  final int quantity;

  InvoiceItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) {
    return InvoiceItem(
      productId: json['productId'],
      name: json['name'],
      price: json['price'].toDouble(),
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }
}