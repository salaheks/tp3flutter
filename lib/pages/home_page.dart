import 'package:flutter/material.dart';
import '../models/product.dart';

class HomePage extends StatelessWidget {
  final List<Product> products = [
    Product('Laptop HP', 9000, 'Ordinateur portable performant 16Go RAM'),
    Product('iPhone 15', 15000, 'Smartphone dernière génération'),
    Product('Casque JBL', 800, 'Casque sans fil Bluetooth'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🛍️ Catalogue de produits'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/details', arguments: product);
              },
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.deepPurple[100],
                    child: Icon(Icons.shopping_bag, color: Colors.deepPurple),
                  ),
                  title: Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(
                    '${product.price} MAD',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios,
                      color: Colors.deepPurple),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
