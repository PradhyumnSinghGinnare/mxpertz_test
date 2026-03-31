import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [

                    const Icon(Icons.menu),

                    const Spacer(),

                    Image.asset(
                      "assets/logo.png",
                      width: 63.05,
                      height: 33.57,
                    ),

                    const Spacer(),

                    const Icon(Icons.search),
                    const SizedBox(width: 12),
                    const Icon(Icons.qr_code_scanner),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Greeting
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Hi, Andrea",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "What are you looking for today?",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// Banner
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                height: 210.91,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: AssetImage("assets/banner.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Category Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: const [
                    Text(
                      "Categories",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    Text(
                      "See More",
                      style: TextStyle(color: Colors.orange),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Category Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [

                    CategoryItem(image: "assets/p1.png", label: "Beauty"),
                    CategoryItem(image: "assets/p2.png", label: "Offers"),
                    CategoryItem(image: "assets/p3.png", label: "Fashion"),
                    CategoryItem(image: "assets/p4.png", label: "Home"),
                    CategoryItem(image: "assets/p5.png", label: "Shirt"),
                    CategoryItem(image: "assets/p6.png", label: "Bag"),
                    CategoryItem(image: "assets/p7.png", label: "Dress"),
                    CategoryItem(image: "assets/p8.png", label: "Mobiles"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Products
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: const [
                    Expanded(child: ProductCard()),
                    SizedBox(width: 10),
                    Expanded(child: ProductCard()),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String image;
  final String label;

  const CategoryItem({
    super.key,
    required this.image,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Image.asset(
              image,
              width: 47,
              height: 47,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Product Image
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: const DecorationImage(
                image: AssetImage("assets/product.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Multi Kit",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const Text(
            "\$500",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 5),

          Row(
            children: const [
              Icon(Icons.star, size: 14, color: Colors.orange),
              SizedBox(width: 4),
              Text("4.6"),
              SizedBox(width: 6),
              Text("86 Reviews", style: TextStyle(fontSize: 12))
            ],
          ),

          const SizedBox(height: 5),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              "+ Add",
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          )
        ],
      ),
    );
  }
}