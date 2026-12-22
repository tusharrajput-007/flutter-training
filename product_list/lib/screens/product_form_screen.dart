import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/product.dart';
import '../models/product_data.dart';

void showProductForm(BuildContext context, {int? index}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: ProductFormScreen(index: index),
      ),
    ),
  );
}

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key, this.index});

  final int? index;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final nameController = TextEditingController();
  final imageUrlController = TextEditingController();
  final priceController = TextEditingController();

  String? errorMessage;

  @override
  void initState() {
    super.initState();
    if (widget.index != null) {
      Product product = Provider.of<ProductData>(
        context,
        listen: false,
      ).products[widget.index!];
      nameController.text = product.name;
      imageUrlController.text = product.imageUrl;
      priceController.text = product.price.toString();
    }
  }

  void saveProduct() {
    String name = nameController.text.trim();
    double? price = double.tryParse(priceController.text.trim());

    if (name.isEmpty || price == null) {
      setState(() {
        errorMessage = 'Please enter a product name and a valid price';
      });
      return;
    }

    Product product = Product(
      name: name,
      imageUrl: imageUrlController.text.trim(),
      price: price,
    );

    ProductData productData = Provider.of<ProductData>(context, listen: false);
    if (widget.index == null) {
      productData.addProduct(product);
    } else {
      productData.updateProduct(widget.index!, product);
    }

    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    imageUrlController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.index == null ? 'Add Product' : 'Edit Product',
            textAlign: TextAlign.center,
            style: kTitleTextStyle,
          ),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Product name'),
          ),
          TextField(
            controller: imageUrlController,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(labelText: 'Product image URL'),
          ),
          TextField(
            controller: priceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Price'),
          ),
          const SizedBox(height: 12.0),
          if (errorMessage != null) Text(errorMessage!, style: kErrorTextStyle),
          const SizedBox(height: 12.0),
          ElevatedButton(
            onPressed: saveProduct,
            child: Text(widget.index == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }
}
