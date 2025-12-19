import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();

  List<String> recentSearches = [
    "iPhone 13 Pro Max",
    "Gaming PC",
    "Honda Civic",
    "Macbook Pro",
  ];

  List<Map<String, String>> popularCategories = [
    {"name": "Mobiles", "img": "assets/categories/mobiles.jpeg"},
    {"name": "Vehicles", "img": "assets/categories/car.jpg"},
    {"name": "Electronics", "img": "assets/categories/electronics.jpeg"},
    {"name": "Furniture", "img": "assets/categories/furniture.jpeg"},
    {"name": "Property", "img": "assets/categories/property.jpeg"},
    {"name": "Clothes", "img": "assets/categories/clothes.webp"},
  ];

  List<String> suggestions = [
    "iPhone 14 Pro",
    "iPhone 14 Pro Max",
    "iPhone 13 Pro",
    "iPhone 12",
    "chair",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        hintText: "Search here",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: const Color(0xFFF4F4F4),
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        hintStyle: GoogleFonts.poppins(fontSize: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF8364E8),
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // RESULTS OR DEFAULT UI
            Expanded(
              child: searchController.text.isEmpty
                  ? buildDefaultSearchUI()
                  : buildSearchSuggestions(),
            ),
          ],
        ),
      ),
    );
  }
  // DEFAULT SEARCH UI
  Widget buildDefaultSearchUI() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //RECENT SEARCHES
          Text(
            "Recent Searches",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: recentSearches.map((item) {
              return Chip(
                label: Text(
                  item,
                  style: GoogleFonts.poppins(fontSize: 12),
                ),
                labelPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                backgroundColor: const Color(0xFFF4F4F4),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          // -------- POPULAR CATEGORIES ----------
          Text(
            "Popular Categories",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: popularCategories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final item = popularCategories[index];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // FULL IMAGE (100%)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.asset(
                        item["img"]!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  //TEXT BELOW IMAGE
                  Text(
                    item["name"]!,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF8364E8),
                    ),
                  )
                ],
              );
            },
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  //SUGGESTIONS LIST WHEN TYPING
  Widget buildSearchSuggestions() {
    String query = searchController.text.toLowerCase();

    List<String> filtered = suggestions
        .where((s) => s.toLowerCase().contains(query))
        .toList();

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.search),
          title: Text(
            filtered[index],
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          onTap: () {},
        );
      },
    );
  }
}
