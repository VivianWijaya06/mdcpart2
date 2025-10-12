import 'package:flutter/material.dart';
import 'model/product.dart';
import 'model/products_repository.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({Key? key}) : super(key: key);

  Product? _getProductById(int id) {
    final allProducts = ProductsRepository.loadProducts(Category.All);
    try {
      return allProducts.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  void _addToCart(BuildContext context, Product product) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added ${product.name} to cart')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)!.settings.arguments;

    int? productId;
    if (arguments is int) {
      productId = arguments;
    } else if (arguments is String) {
      productId = int.tryParse(arguments);
    }

    if (productId == null) {
      return _buildErrorScreen(context, 'Invalid product ID');
    }

    final product = _getProductById(productId);

    if (product == null) {
      return _buildErrorScreen(context, 'Product not found');
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              product.assetName,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 300,
                  color: Colors.grey[200],
                  child:
                      const Icon(Icons.fastfood, size: 64, color: Colors.grey),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.hargaRupiah,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Colors.green[700],
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Category: ${product.category.toString().split('.').last}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.isFeatured
                        ? '⭐ Featured Product'
                        : 'Standard Product',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Description:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Delicious ${product.name.toLowerCase()} that will satisfy your cravings. '
                    'Made with fresh ingredients and prepared with care.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addToCart(context, product),
        child: const Icon(Icons.shopping_cart),
      ),
    );
  }

  Widget _buildErrorScreen(BuildContext context, String message) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
