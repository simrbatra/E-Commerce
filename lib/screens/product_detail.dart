import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetail extends StatelessWidget {
  static const routeName = '/product';
  final Product product;
  final Function(Product) addToCart;

  ProductDetail({
    required this.product,
    required this.addToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(product.imageUrl, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Price: ₹${product.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 16),
                  Text(
                    'This is a demo product description. You can modify this text to describe the product in detail.',
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      addToCart(product);
                      final snackBar = SnackBar(content: Text('Added to cart'));
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    },
                    child: Text('Add to cart'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
