import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/product_data.dart';
import 'screens/products_screen.dart';

void main() {
  runApp(const ProductListApp());
}

class ProductListApp extends StatelessWidget {
  const ProductListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductData(),
      child: const MaterialApp(home: ProductsScreen()),
    );
  }
}
