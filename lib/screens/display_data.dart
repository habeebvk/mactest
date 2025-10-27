import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mactest/screens/data_list.dart';
import '../db_helper.dart';
import '../models/product_model.dart';
import '../screens/product_list.dart';


class DisplayData extends StatefulWidget {
  const DisplayData({super.key});

  @override
  State<DisplayData> createState() => _DisplayDataState();
}

class _DisplayDataState extends State<DisplayData> {
  final DBHelper dbHelper = DBHelper();
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() async {
    final data = await dbHelper.getProducts();
    setState(() => products = data);
  }

  void _deleteProduct(int id) async {
    await dbHelper.deleteProduct(id);
    _loadProducts();
  }

  void _editProduct(Product product) async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductList(product: product),
      ),
    );
    if (updated == true) _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text('Product List', style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ProductListWidget(
          products: products,
          onEdit: _editProduct,
          onDelete: _deleteProduct,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final added = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductList()),
          );
          if (added == true) _loadProducts();
        },
      ),
    );
  }
}
