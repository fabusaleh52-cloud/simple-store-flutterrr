import 'package:flutter/material.dart';
import '../models/product.dart';

class HomeScreen extends StatefulWidget {
  final List<Product> products;
  final int cartCount;
  final void Function(Product product) onOpenDetails;
  final void Function(Product product) onAddToCart;
  final VoidCallback onOpenCart;
  final VoidCallback onOpenProfile;

  const HomeScreen({
    super.key,
    required this.products,
    required this.cartCount,
    required this.onOpenDetails,
    required this.onAddToCart,
    required this.onOpenCart,
    required this.onOpenProfile,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = <String>{
      'All',
      for (final p in widget.products) p.category,
    }.toList();

    final filtered = _selectedCategory == 'All'
        ? widget.products
        : widget.products.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Store'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: widget.onOpenProfile,
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: widget.onOpenCart,
              ),
              if (widget.cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 9,
                    child: Text(
                      '${widget.cartCount}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = categories[index];
                return ChoiceChip(
                  label: Text(cat),
                  selected: _selectedCategory == cat,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final product = filtered[index];
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text('${product.badge} • \$${product.price.toStringAsFixed(2)}'),
                  onTap: () => widget.onOpenDetails(product),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_shopping_cart),
                    onPressed: () => widget.onAddToCart(product),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
