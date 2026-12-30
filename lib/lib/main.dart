import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/details_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const StoreApp());
}

class StoreApp extends StatefulWidget {
  const StoreApp({super.key});

  @override
  State<StoreApp> createState() => _StoreAppState();
}

class _StoreAppState extends State<StoreApp> {
  final List<Product> _products = const [
    Product(
      id: 'p1',
      name: 'Wireless Headphones',
      category: 'Audio',
      price: 79.99,
      badge: 'Best Seller',
      description: 'Over-ear wireless headphones with noise reduction.',
    ),
    Product(
      id: 'p2',
      name: 'Mechanical Keyboard',
      category: 'Tech',
      price: 109.00,
      badge: 'New',
      description: 'Compact tactile keyboard for coding and daily work.',
    ),
    Product(
      id: 'p3',
      name: 'USB-C Hub',
      category: 'Tech',
      price: 34.50,
      badge: 'Value',
      description: 'Multi-port adapter with HDMI, USB 3.0, and PD charging.',
    ),
    Product(
      id: 'p4',
      name: 'Desk Lamp',
      category: 'Home',
      price: 29.00,
      badge: 'Popular',
      description: 'Adjustable LED lamp with warm and cool modes.',
    ),
  ];

  String? _userEmail;
  final List<CartItem> _cart = [];
  final List<Order> _orders = [];

  int get _cartCount =>
      _cart.fold(0, (sum, item) => sum + item.quantity);

  void _addToCart(Product product) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        _cart[index].quantity += 1;
      } else {
        _cart.add(CartItem(product: product));
      }
    });
  }

  void _updateQuantity(String productId, int delta) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == productId);
      if (index < 0) return;
      final nextQty = _cart[index].quantity + delta;
      if (nextQty <= 0) {
        _cart.removeAt(index);
      } else {
        _cart[index].quantity = nextQty;
      }
    });
  }

  void _checkout(BuildContext context) {
    if (_cart.isEmpty) return;
    final itemsCopy = _cart
        .map((item) => CartItem(product: item.product, quantity: item.quantity))
        .toList();
    final total = itemsCopy.fold(
      0.0,
      (sum, item) => sum + item.product.price * item.quantity,
    );

    setState(() {
      _orders.insert(
        0,
        Order(
          id: '${_orders.length + 1001}',
          userEmail: _userEmail ?? 'guest@example.com',
          items: itemsCopy,
          total: total,
        ),
      );
      _cart.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order placed')),
    );
  }

  void _openDetails(BuildContext context, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailsScreen(
          product: product,
          onAddToCart: () {
            _addToCart(product);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Added ${product.name} to cart')),
            );
          },
          onOpenCart: () => _openCart(context),
        ),
      ),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CartScreen(
          items: _cart,
          onUpdateQuantity: _updateQuantity,
          onCheckout: () => _checkout(context),
        ),
      ),
    );
  }

  void _openProfile(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          userEmail: _userEmail,
          orders: _orders,
          onLogout: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
            setState(() => _userEmail = null);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Store',
      home: _userEmail == null
          ? LoginScreen(
              onLogin: (email) => setState(() => _userEmail = email),
            )
          : Builder(
              builder: (context) => HomeScreen(
                products: _products,
                cartCount: _cartCount,
                onOpenDetails: (product) => _openDetails(context, product),
                onAddToCart: _addToCart,
                onOpenCart: () => _openCart(context),
                onOpenProfile: () => _openProfile(context),
              ),
            ),
    );
  }
}
