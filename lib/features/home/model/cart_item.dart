class CartItem {
  final String dishName;
  final double dishPrice;
  int quantity;

  CartItem({
    required this.dishName,
    required this.dishPrice,
    this.quantity = 1,
  });

  Map<String, dynamic> toMap() => {
    'dishName': dishName,
    'dishPrice': dishPrice,
    'quantity': quantity,
  };
}
