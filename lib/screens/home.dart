import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mactest/screens/login.dart';
import 'package:mactest/screens/display_data.dart';
import 'package:mactest/models/product_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    void _navigateToProductList() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DisplayData(
            onEdit: (Product product) {}, // empty callbacks for now
            onDelete: (int id) {},
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Home', style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome, Admin!",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logout Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: Text(
                    "Logout",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),

                // ✅ Product List Button
                ElevatedButton(
                  onPressed: _navigateToProductList,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.black),
                  ),
                  child: Text(
                    "Product List",
                    style: GoogleFonts.poppins(color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
