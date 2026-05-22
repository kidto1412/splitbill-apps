import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class Receipt extends Equatable {
  final String id;
  final String storeName;
  final DateTime date;
  final List<ReceiptItem> items;
  final double tax;
  final double serviceCharge;
  final double total;
  final String? imageUrl;

  Receipt({
    String? id,
    required this.storeName,
    required this.date,
    required this.items,
    this.tax = 0,
    this.serviceCharge = 0,
    required this.total,
    this.imageUrl,
  }) : id = id ?? const Uuid().v4();

  @override
  List<Object?> get props => [id, storeName, date, items, tax, serviceCharge, total, imageUrl];
}

class ReceiptItem extends Equatable {
  final String id;
  final String name;
  final int quantity;
  final double price;
  final double totalPrice;
  final ItemAssignment? assignment;

  ReceiptItem({
    String? id,
    required this.name,
    required this.quantity,
    required this.price,
    String? assignment,
  })  : id = id ?? const Uuid().v4(),
        totalPrice = price * quantity,
        assignment = assignment != null ? ItemAssignment.fromJson(assignment) : null;

  @override
  List<Object?> get props => [id, name, quantity, price, totalPrice, assignment];
}

class ItemAssignment extends Equatable {
  final String personId;
  final double? percentage;
  final int? quantity;

  const ItemAssignment({
    required this.personId,
    this.percentage,
    this.quantity,
  });

  factory ItemAssignment.fromJson(String json) {
    // Parse JSON string
    return const ItemAssignment(personId: '');
  }

  Map<String, dynamic> toJson() => {
        'personId': personId,
        'percentage': percentage,
        'quantity': quantity,
      };

  @override
  List<Object?> get props => [personId, percentage, quantity];
}

class Person extends Equatable {
  final String id;
  final String name;
  final double totalOwed;
  final List<ItemAssignment> assignedItems;

  Person({
    String? id,
    required this.name,
    this.totalOwed = 0,
    List<ItemAssignment>? assignedItems,
  })  : id = id ?? const Uuid().v4(),
        assignedItems = assignedItems ?? [];

  @override
  List<Object?> get props => [id, name, totalOwed, assignedItems];
}