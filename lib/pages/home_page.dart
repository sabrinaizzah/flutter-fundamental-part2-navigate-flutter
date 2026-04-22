import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 Data produk
    final List<Item> items = [
      Item(
        name: "Kue Bolen",
        image: "assets/kue_bolen.jpg",
        price: 5000,
        stock: 10,
        rating: 4.5,
      ),
      Item(
        name: "Cake Ulang Tahun",
        image: "assets/kue_ultah.jpg",
        price: 150000,
        stock: 5,
        rating: 4.7,
      ),
      Item(
        name: "Pastry Bakery",
        image: "assets/pastry.jpg",
        price: 30000,
        stock: 10,
        rating: 4.7,
      ),
      Item(
        name: "Roti Asin",
        image: "assets/roti_asin.jpg",
        price: 10000,
        stock: 9,
        rating: 4.7,
      ),
      Item(
        name: "Roti Keset",
        image: "assets/roti_keset.jpg",
        price: 15000,
        stock: 8,
        rating: 4.9,
      ),
      Item(
        name: "Roti Manis",
        image: "assets/roti_manis.jpg",
        price: 8000,
        stock: 20,
        rating: 4.8,
      ),
      Item(
        name: "Roti Tawar",
        image: "assets/roti_tawar.jpg",
        price: 25000,
        stock: 2,
        rating: 4.5,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Toko Roti Online"), centerTitle: true),

      body: Column(
        children: [
          // 🔹 GRID PRODUK
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.9,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/item', arguments: item);
                  },
                  child: Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min, // 🔥 biar tidak terlalu tinggi
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔹 GAMBAR
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(10),
                          ),
                          child: Hero(
                            tag: item.image,
                            child: Image.asset(
                              item.image,
                              height: 100,
                              width: double.infinity,
                              fit: BoxFit.cover,

                              // 🔥 DEBUG kalau gambar error
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 120,
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: Icon(
                                      Icons.broken_image,
                                      size: 40,
                                      color: Colors.red,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        // 🔹 NAMA
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),

                        // 🔹 HARGA
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            "Rp ${item.price}",
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 16,
                              ),
                              Text(" ${item.rating}"),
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

          // 🔹 FOOTER
          Container(
            padding: const EdgeInsets.all(10),
            child: const Text(
              "Nama: Sabrina Izzah Ramadhani | NIM: 244107060013",
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
