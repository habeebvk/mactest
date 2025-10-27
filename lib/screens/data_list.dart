import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';

class ProductListWidget extends StatelessWidget {
  final List<Product> products;
  final Function(Product) onEdit;
  final Function(int) onDelete;

  const ProductListWidget({
    super.key,
    required this.products,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Center(
        child: Text(
          'No products available',
          style: GoogleFonts.poppins(fontSize: 18, color: Colors.black),
        ),
      );
    }

    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          child: ListTile(
            title: Text(product.name,
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500, fontSize: 18)),
            subtitle: Text(
              'Description: ${product.description}\nPrice: ₹${product.price}',
              style: GoogleFonts.poppins(),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.black),
                  onPressed: () => onEdit(product),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.black),
                  onPressed: () => onDelete(product.id!),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
