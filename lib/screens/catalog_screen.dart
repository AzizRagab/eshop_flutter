import 'package:flutter/material.dart';
import '../models/product.dart';

final demoProducts = [
  Product(id: 'p1', title: 'Neon Headphones', price: 59.9, image: 'assets/images/img1.png'),
  Product(id: 'p2', title: 'Gaming Mouse', price: 39.0, image: 'assets/images/img2.png'),
  Product(id: 'p3', title: 'Smart Watch', price: 89.0, image: 'assets/images/img3.png'),
];

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: demoProducts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (ctx, i) {
        final p = demoProducts[i];
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF16161A),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0x3300F5D4)),
          ),
          child: ListTile(
            leading: Image.asset(p.image, width: 56, height: 56, fit: BoxFit.cover),
            title: Text(p.title),
            subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
            trailing: const Icon(Icons.chevron_right),
          ),
        );
      },
    );
  }
}
