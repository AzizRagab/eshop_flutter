import 'package:flutter/material.dart';
import 'catalog_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('E‑Shop'),
        bottom: TabBar(
          controller: _tab,
          tabs: const [
            Tab(icon: Icon(Icons.store), text: 'Catalog'),
            Tab(icon: Icon(Icons.shopping_cart), text: 'Cart'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: const [
          CatalogScreen(),
          _CartPlaceholder(),
        ],
      ),
    );
  }
}

class _CartPlaceholder extends StatelessWidget {
  const _CartPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.shopping_bag_outlined, size: 72, color: Color(0xFF00F5D4)),
          SizedBox(height: 12),
          Text('Your cart is empty'),
        ],
      ),
    );
  }
}
