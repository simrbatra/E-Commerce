import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatelessWidget {
  final List<Product> products;
  final Map<int, int> cart;
  final Function(Product) addToCart;
  final Function(Product) removeFromCart;
  final VoidCallback clearCart;

  CartScreen({
    required this.products,
    required this.cart,
    required this.addToCart,
    required this.removeFromCart,
    required this.clearCart,
  });

  @override
  Widget build(BuildContext context) {
    List<Product> items = cart.keys.map((id) => products.firstWhere((p) => p.id == id)).toList();

    double total = 0;
    for (var p in items) {
      total += p.price * (cart[p.id] ?? 0);
    }

    return Scaffold(
      appBar: AppBar(title: Text('Your Cart')),
      body: items.isEmpty
          ? Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, idx) {
                      final p = items[idx];
                      final qty = cart[p.id] ?? 0;
                      return ListTile(
                        leading: Image.network(p.imageUrl, width: 56, fit: BoxFit.cover),
                        title: Text(p.name),
                        subtitle: Text('₹${p.price.toStringAsFixed(2)} x $qty'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove),
                              onPressed: () => removeFromCart(p),
                            ),
                            Text('$qty'),
                            IconButton(
                              icon: Icon(Icons.add),
                              onPressed: () => addToCart(p),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Total: ₹${total.toStringAsFixed(2)}', style: TextStyle(fontSize: 20)),
                      SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          // Demo checkout action
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text('Checkout'),
                              content: Text('This is a demo app. Implement payment here.'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
                                TextButton(
                                  onPressed: () {
                                    clearCart();
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order placed (demo)')));
                                    Navigator.pop(context);
                                  },
                                  child: Text('Place order'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
