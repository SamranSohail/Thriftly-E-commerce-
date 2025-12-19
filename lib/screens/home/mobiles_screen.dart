// mobiles_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'productdetailsscreen.dart';
import '../../models/product.dart';

class MobilesScreen extends StatelessWidget {
  const MobilesScreen({super.key});

  final List<Map<String, String>> mobileProducts = const [
    {
      "image": "assets/iphone11.jpeg",
      "title": "iPhone 11",
      "price": "Rs 98,000",
      "desc": "128GB, PTA approved"
    },
    {
      "image": "assets/hplaptop.jpg",
      "title": "HP Laptop",
      "price": "Rs 58,000",
      "desc": "i5, SSD 256GB"
    },
    {
      "image": "assets/categories/iphone17.jpeg",
      "title": "Iphone 17",
      "price": "Rs 300,000",
      "desc": "48MP Dual Fusion Camera System"
    },
    {
      "image": "assets/categories/mobile2.jpeg",
      "title": "Samsung Galaxy S21",
      "price": "Rs 150,000",
      "desc": "64MP Camera, 8GB RAM"
    },
    {
      "image": "assets/categories/mobile3.jpeg",
      "title": "Q Mobile Z12",
      "price": "Rs 50,000",
      "desc": "5.5-inch Display, 3GB RAM"
    },
    {
      "image": "assets/categories/mobile4.jpeg",
      "title": "Samsung Galaxy S24 Ultra",
      "price": "Rs 350,000",
      "desc": "6.8-inch titanium frame"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mobiles",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFF8364E8),
        iconTheme: const IconThemeData(color: Colors.white),
      ),


      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: mobileProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 260,
          ),
          itemBuilder: (context, index) {
            final product = mobileProducts[index];
            return GestureDetector(
              onTap: () {
                final p = Product(
                  title: product['title']!,
                  description: product['desc']!,
                  price: product['price']!,
                  category: 'mobiles',
                  imageUrl: product['image']!,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsScreen(product: p),
                  ),
                );
              },
              child: Card(
                elevation: 1.5,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(14)),
                      child: Image.asset(
                        product["image"]!,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product["title"]!,
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600, fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(product["desc"]!,
                              style: GoogleFonts.poppins(
                                  fontSize: 11, color: Colors.grey),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 8),
                          Text(product["price"]!,
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF8364E8))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
