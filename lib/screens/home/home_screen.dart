import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'search_screen.dart';
import 'productdetailsscreen.dart';
import 'bikes_screen.dart';
import 'property_screen.dart';
import 'furniture_screen.dart';
import 'clothes_screen.dart';
import '../../models/product.dart';
import 'package:get/get.dart';

// -------------------- Placeholder Screens --------------------
class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("Chats")),
    body: const Center(child: Text("Chats Screen")),
  );
}

class MyAdsScreen extends StatelessWidget {
  const MyAdsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("My Ads")),
    body: const Center(child: Text("My Ads Screen")),
  );
}

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("Account")),
    body: const Center(child: Text("Account Screen")),
  );
}

class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("Add Item")),
    body: const Center(child: Text("Add Item Screen")),
  );
}

// -------------------- HomeScreen --------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> products = const [
    {
      "image": "assets/chair.jpeg",
      "title": "Stylish Chair",
      "price": "Rs 4,500",
      "desc": "Solid wood, almost new"
    },
    {
      "image": "assets/iphone11.jpeg",
      "title": "iPhone 11",
      "price": "Rs 98,000",
      "desc": "128GB, PTA approved"
    },
    {
      "image": "assets/mountainbike.jpeg",
      "title": "Mountain Bike",
      "price": "Rs 22,000",
      "desc": "Dual disc brakes"
    },
    {
      "image": "assets/modrentable.jpeg",
      "title": "Modern Table",
      "price": "Rs 7,800",
      "desc": "Steel legs, premium"
    },
    {
      "image": "assets/hplaptop.jpg",
      "title": "HP Laptop",
      "price": "Rs 58,000",
      "desc": "i5, SSD 256GB"
    },
    {
      "image": "assets/washingmachine.jpeg",
      "title": "Washing Machine",
      "price": "Rs 14,500",
      "desc": "Fully functional"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: buildBottomNav(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              topBar(context),
              const SizedBox(height: 16),
              locationBox(),
              const SizedBox(height: 20),

              //  BROWSE CATEGORIES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Browse Categories",
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  Text(
                    "See more",
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: const Color(0xFF8364E8)),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              categoryList(context),
              const SizedBox(height: 24),

              //  FEATURED
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Featured items",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  Text("See more",
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: const Color(0xFF8364E8))),
                ],
              ),
              const SizedBox(height: 20),
              featuredGrid(context),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- TOP BAR ----------------
  Widget topBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Thriftly",
            style: GoogleFonts.poppins(
                color: const Color(0xFF8364E8),
                fontSize: 32,
                fontWeight: FontWeight.bold)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300)),
          child: Row(
            children: [
              Text("Accessories", style: GoogleFonts.poppins(fontSize: 13)),
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down)
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => const SearchScreen()));
          },
          child: const Icon(Icons.search, size: 26),
        ),
        const Icon(Icons.notifications_none, size: 26),
      ],
    );
  }

  // ---------------- LOCATION BOX ----------------
  Widget locationBox() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300)),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, color: Colors.black, size: 22),
          const SizedBox(width: 8),
          Expanded(
              child: Text("Gulberg Phase 4, Lahore",
                  style: GoogleFonts.poppins(fontSize: 14))),
          const Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }

  // ---------------- CATEGORY LIST ----------------
  Widget categoryList(BuildContext context) {
    final List<Map<String, dynamic>> data = [
      {"icon": Icons.phone_iphone, "name": "Mobiles"},
      {"icon": Icons.directions_car, "name": "Vehicles"},
      {"icon": Icons.pedal_bike, "name": "Bikes"},
      {"icon": Icons.home_filled, "name": "Property"},
      {"icon": Icons.chair, "name": "Furniture"},
      {"icon": Icons.checkroom, "name": "Clothes"},
    ];

    return SizedBox(
      height: 95,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: data.map((c) {
          return InkWell(
            onTap: () {
              if (c["name"] == "Mobiles") {
                Get.toNamed('/mobiles');
              } else if (c["name"] == "Vehicles") {
                Get.toNamed('/vehicles');
              } else if (c["name"] == "Bikes") {
                Get.toNamed('/bikes');
              } else if (c["name"] == "Furniture") {
                Get.toNamed('/furniture');
              } else if (c["name"] == "Clothes") {
                Get.toNamed('/clothes');
              } else if (c["name"] == "Property") {
                Get.toNamed('/property');
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: const BoxDecoration(
                      color: Color(0xFFF5EFFF), shape: BoxShape.circle),
                  child: Icon(c["icon"], size: 28, color: const Color(0xFF8364E8)),
                ),
                const SizedBox(height: 6),
                Text(c["name"],
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: Colors.black87)),
              ],
            ),
          );

        }).toList(),
      ),
    );
  }

  // ---------------- PRODUCT GRID ----------------
  Widget featuredGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 260,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(
          onTap: () {
            final p = Product(
              title: product['title']!,
              description: product['desc']!,
              price: product['price']!,
              category: 'featured',
              imageUrl: product['image']!,
            );
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => ProductDetailsScreen(product: p)));
          },
          child: Card(
            elevation: 1.5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                  child: Image.asset(product["image"]!,
                      height: 150, width: double.infinity, fit: BoxFit.cover),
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
                          style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey),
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
    );
  }

  // ---------------- BOTTOM NAVIGATION ----------------
  Widget buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade300, blurRadius: 10, offset: const Offset(0, -2))
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          navItem(Icons.home, "Home", true, onTap: () {}),
          navItem(Icons.chat_bubble_outline, "Chats", false, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatsScreen()));
          }),
          // PLUS BUTTON
          InkWell(
            onTap: () {
              // Use Get navigation to ensure bindings for ProductForm are applied
              Get.toNamed('/productForm');
            },
            child: Container(
              height: 62,
              width: 62,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF8364E8), width: 3)),
              child: Container(
                decoration: const BoxDecoration(
                    color: Color(0xFF8364E8), shape: BoxShape.circle),
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ),
          ),
          navItem(Icons.list_alt, "My Ads", false, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const MyAdsScreen()));
          }),
          navItem(Icons.person_outline, "Account", false, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountScreen()));
          }),
        ],
      ),
    );
  }

  Widget navItem(IconData icon, String label, bool active, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 26, color: active ? const Color(0xFF8364E8) : Colors.grey),
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 12, color: active ? const Color(0xFF8364E8) : Colors.grey)),
        ],
      ),
    );
  }
}
