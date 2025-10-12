import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'model/product.dart';
import 'model/products_repository.dart';
import 'supplemental/asymmetric_view.dart';
import 'category_menu_page.dart';
import 'backdrop.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Category _currentCategory = Category.All;

  void _onCategoryTap(Category category) {
    setState(() {
      _currentCategory = category;
    });
  }

  void _onProductTap(Product product) {
    Navigator.pushNamed(
      context,
      '/product',
      arguments: product.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Backdrop(
      currentCategory: _currentCategory,
      frontLayer: AsymmetricView(
        products: ProductsRepository.loadProducts(_currentCategory),
        onProductTap: _onProductTap,
      ),
      backLayer: CategoryMenuPage(
        currentCategory: _currentCategory,
        onCategoryTap: _onCategoryTap,
      ),
      frontTitle: const Text('COOKPEDIA'),
      backTitle: const Text('MENU'),
    );
  }
}
