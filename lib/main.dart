import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Product> products = [
    Product(id: 1, name: 'Classic Watch', price: 79.99, imageUrl: 'https://picsum.photos/seed/p1/400/400'),
    Product(id: 2, name: 'Leather Wallet', price: 39.50, imageUrl: 'https://picsum.photos/seed/p2/400/400'),
    Product(id: 3, name: 'Retro Sunglasses', price: 24.00, imageUrl: 'https://picsum.photos/seed/p3/400/400'),
    Product(id: 4, name: 'Running Shoes', price: 89.99, imageUrl: 'https://picsum.photos/seed/p4/400/400'),
    Product(id: 5, name: 'Backpack', price: 54.25, imageUrl: 'https://picsum.photos/seed/p5/400/400'),
  ];

  final Map<int, int> cart = {}; // productId -> quantity

  void addToCart(Product p) {
    setState(() {
      cart[p.id] = (cart[p.id] ?? 0) + 1;
    });
  }

  void removeFromCart(Product p) {
    setState(() {
      if (cart.containsKey(p.id)) {
        final q = cart[p.id]!;
        if (q <= 1) cart.remove(p.id);
        else cart[p.id] = q - 1;
      }
    });
  }

  void clearCart() {
    setState(() {
      cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(
              products: products,
              cart: cart,
              addToCart: addToCart,
            ),
        '/cart': (context) => CartScreen(
              products: products,
              cart: cart,
              addToCart: addToCart,
              removeFromCart: removeFromCart,
              clearCart: clearCart,
            ),
      },
      onGenerateRoute: (settings) {
        if (settings.name == ProductDetail.routeName) {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
              builder: (_) => ProductDetail(
                    product: product,
                    addToCart: addToCart,
                  ));
        }
        return null;
      },
    );
  }
}
