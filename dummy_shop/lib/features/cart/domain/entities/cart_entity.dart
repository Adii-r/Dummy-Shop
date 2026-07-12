class CartItemEntity {
  final int id;
  final String title;
  final String thumbnail;
  final double price;
  final int quantity;

  const CartItemEntity({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      id: id,
      title: title,
      thumbnail: thumbnail,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }
}
