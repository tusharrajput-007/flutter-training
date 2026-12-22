import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/product_data.dart';
import '../screens/product_form_screen.dart';
import 'product_tile.dart';

class ProductsList extends StatelessWidget {
  const ProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductData>(
      builder: (context, productData, child) {
        return ListView.builder(
          itemCount: productData.productCount,
          itemBuilder: (context, index) {
            return ProductTile(
              product: productData.products[index],
              onEdit: () {
                showProductForm(context, index: index);
              },
            );
          },
        );
      },
    );
  }
}
