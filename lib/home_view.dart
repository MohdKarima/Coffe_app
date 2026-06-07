import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  final String userName;

  const HomeView({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.brown,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Good afternoon,"),
                      Text(
                        userName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B0702),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 174, 106, 57),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "LIMITED SEASONAL PREMIUM",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            "Caramel Macchiato Melt",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Enjoy up to 30 points on our freshly prepped, caramel drizzle roasts this weekend!",
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.brown.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.coffee,
                        color: Colors.brown,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),

              Row(
                children: [
                  const Text(
                    "BOUTIQUE COFFEE MENU",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "8 BREWS MATCHING",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 10,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  productCard(
                    image: "lib/images/Caramel Macchiato.png",
                    title: "Caramel Macchiato",
                    price: "19 AED",
                    rating: "4.8",
                  ),
                  const SizedBox(width: 16),
                  productCard(
                    image: "lib/images/Espresso Double shot.png",
                    title: "Espresso Double shot",
                    price: "12 AED",
                    rating: "4.9",
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  productCard(
                    image: "lib/images/Iced Vanilla Latte.png",
                    title: "Iced Vanilla Latte",
                    price: "20 AED",
                    rating: "4.7",
                  ),
                  const SizedBox(width: 16),
                  productCard(
                    image: "lib/images/Almond Croissant.png",
                    title: "Almond Croissant",
                    price: "25 AED",
                    rating: "4.9",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryButton(String text, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.brown : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget productCard({
    required String image,
    required String title,
    required String price,
    required String rating,
  }) {
    return Expanded(
      child: Container(
        height: 260,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    image,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "⭐ $rating",
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Text(
              "HOT COFFEE",
              style: TextStyle(
                color: Colors.brown,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const Spacer(),
            Row(
              children: [
                Text(
                  price,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                CircleAvatar(
                  backgroundColor: Color(0xFF1B0702),
                  child: Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
