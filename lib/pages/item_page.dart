import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as Item;

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: ListView(
        children: [
          Hero(tag: item.image, child: Image.asset(item.image)),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              item.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text("Harga: Rp ${item.price}"),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text("Stok: ${item.stock}"),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text("Rating: ${item.rating} ⭐"),
          ),
        ],
      ),
    );
  }
}
