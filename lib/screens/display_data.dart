import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mactest/db_helper.dart';
import 'package:mactest/models/product_model.dart';
import 'package:mactest/screens/data_list.dart';
import 'package:mactest/screens/product_list.dart';

class DisplayData extends StatefulWidget {
  final Function(Product) onEdit;
  final Function(int) onDelete;

  const DisplayData({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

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
          onEdit: widget.onEdit,
          onDelete: _deleteProduct,
        ),
      ),

      // ✅ Floating Button -> Navigate to Add Product Page
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductList()),
          );
          _loadProducts(); // refresh after returning
        },
      ),
    );
  }
}

