import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../components/products_list.dart';
import '../constants.dart';
import '../models/product_data.dart';
import 'product_form_screen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppColour,
        title: Text(
          'Products (${Provider.of<ProductData>(context).productCount})',
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kAppColour,
        child: const Icon(Icons.add),
        onPressed: () {
          showProductForm(context);
        },
      ),
      body: const Padding(padding: EdgeInsets.all(8.0), child: ProductsList()),
    );
  }
}
