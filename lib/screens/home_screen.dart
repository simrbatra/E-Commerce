import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_tile.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products;
  final Map<int, int> cart;
  final Function(Product) addToCart;

  HomeScreen({
    required this.products,
    required this.cart,
    required this.addToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('E-Commerce Demo'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
              if (cart.values.fold<int>(0, (a, b) => a + b) > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cart.values.fold<int>(0, (a, b) => a + b)}',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final p = products[index];
            return ProductTile(
              product: p,
              onTap: () {
                Navigator.pushNamed(context, '/product', arguments: p);
              },
              addToCart: addToCart,
            );
          },
        ),
      ),
    );
  }
}
