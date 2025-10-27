import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mactest/db_helper.dart';
import 'package:mactest/models/product_model.dart';
import 'package:mactest/screens/display_data.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final DBHelper dbHelper = DBHelper();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  bool isEditing = false;
  int? editId;

  /// Common input border style
  final OutlineInputBorder _inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: Colors.black, width: 1),
  );

  void _saveProduct() async {
    String name = nameController.text.trim();
    String description = descriptionController.text.trim();
    double? price = double.tryParse(priceController.text.trim());

    if (name.isEmpty) {
      _showMessage('Name cannot be empty');
      return;
    }
    if (price == null || price <= 0) {
      _showMessage('Price must be greater than 0');
      return;
    }

    final product = Product(
      id: editId,
      name: name,
      description: description,
      price: price,
    );

    if (isEditing) {
      await dbHelper.updateProduct(product);
      _showMessage('Product updated');
      setState(() {
        isEditing = false;
        editId = null;
      });
    } else {
      await dbHelper.insertProduct(product);
      _showMessage('Product added');
    }

    nameController.clear();
    descriptionController.clear();
    priceController.clear();
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _editProduct(Product product) {
    setState(() {
      isEditing = true;
      editId = product.id;
      nameController.text = product.name;
      descriptionController.text = product.description;
      priceController.text = product.price.toString();
    });
    Navigator.pop(context);
  }

  void _deleteProduct(int id) async {
    await dbHelper.deleteProduct(id);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text('Product Manager', style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Align(
          alignment: Alignment.center,
          child: Container(
            width: MediaQuery.of(context).size.width / 1.5,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Product Info",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Name Field
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    border: _inputBorder,
                    enabledBorder: _inputBorder,
                    focusedBorder: _inputBorder.copyWith(
                      borderSide:
                          const BorderSide(color: Colors.black, width: 1),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Description Field
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    border: _inputBorder,
                    enabledBorder: _inputBorder,
                    focusedBorder: _inputBorder.copyWith(
                      borderSide:
                          const BorderSide(color: Colors.blueAccent, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Price Field
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Price',
                    border: _inputBorder,
                    enabledBorder: _inputBorder,
                    focusedBorder: _inputBorder.copyWith(
                      borderSide:
                          const BorderSide(color: Colors.blueAccent, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Submit Button
                ElevatedButton(
                  onPressed: _saveProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    minimumSize: const Size(120, 50),
                  ),
                  child: Text(
                    isEditing ? 'Update Product' : 'Add Product',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.list,color: Colors.white,),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DisplayData(
                onEdit: _editProduct,
                onDelete: _deleteProduct,
              ),
            ),
          );
        },
      ),
    );
  }
}
