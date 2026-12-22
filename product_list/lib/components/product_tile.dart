import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../models/product.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, required this.onEdit});

  final Product product;
  final void Function() onEdit;

  Widget buildPlaceholder() {
    return Container(
      width: kImageSize,
      height: kImageSize,
      color: Colors.grey.shade300,
      child: const Icon(Icons.image),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: product.imageUrl.isEmpty
            ? buildPlaceholder()
            : Image.network(
                product.imageUrl,
                width: kImageSize,
                height: kImageSize,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    buildPlaceholder(),
              ),
        title: Text(product.name, style: kProductNameTextStyle),
        subtitle: Text('$kCurrency ${product.price.toStringAsFixed(2)}', style: kPriceTextStyle),
        trailing: IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
      ),
    );
  }
}
