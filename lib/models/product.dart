class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String badge;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.badge,
    required this.description,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class Order {
  final String id;
  final String userEmail;
  final List<CartItem> items;
  final double total;

  const Order({
    required this.id,
    required this.userEmail,
    required this.items,
    required this.total,
  });
}
