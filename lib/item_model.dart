import 'package:hive/hive.dart';
part 'item_model.g.dart';


@HiveType(typeId: 0)
class InventoryItem{
  @HiveField(0)
  final String barcode;
  @HiveField(1)
  final String itemName;
  @HiveField(2)
  int quantity;
  @HiveField(3)
  final DateTime date;
  @HiveField(4)
  String price;
  @HiveField(5)
  int part;

  InventoryItem({
    required this.barcode,
    required this.itemName,
    required this.quantity,
    required this.date,
    required this.price,
    required this.part,
  });
  factory InventoryItem.fromJson(Map<String, dynamic>json){
    final String safeBarcode = json['item_code']?.toString() ?? 'N/A';
    final String safeItemName = json['item_name']?.toString() ?? 'Unknown Item';
    final String safePrice = json['item_price']?.toString() ?? '0';
    final int safePart = (json['parts'] is int)
        ? json['parts'] as int
        : int.tryParse(json['parts']?.toString() ?? '') ?? 0;

    return InventoryItem(
      barcode: safeBarcode,
      itemName: safeItemName,
      quantity: 0,
      date: DateTime.now(),
      price: safePrice,
      part: safePart,
    );
  }
}