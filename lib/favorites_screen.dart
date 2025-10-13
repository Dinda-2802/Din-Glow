import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/product.dart';
import 'product_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Product> favoriteProducts = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  // 🔄 Load data favorit dari SharedPreferences
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favoriteNames = prefs.getStringList('favorite_products') ?? [];

    // Ambil data dari daftar semua produk
    final allProducts = Product.allProducts;
    favoriteProducts =
        allProducts.where((p) => favoriteNames.contains(p.name)).toList();

    setState(() {}); // Refresh tampilan setelah data dimuat
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Favorit Saya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink.shade200,
      ),
      body: favoriteProducts.isEmpty
          ? const Center(
              child: Text(
                "Belum ada produk favorit ❤️",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadFavorites,
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(10),
                itemCount: favoriteProducts.length,
                separatorBuilder: (context, index) =>
                    const Divider(thickness: 0.8),
                itemBuilder: (context, index) {
                  final product = favoriteProducts[index];
                  return ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        product.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 16),
                    ),
                    subtitle: Text(
                      'Rp ${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                          color: Colors.pinkAccent, fontSize: 14),
                    ),
                    trailing: const Icon(Icons.favorite, color: Colors.pink),
                    onTap: () async {
                      await Future.delayed(const Duration(milliseconds: 100));
                      if (!mounted) return;
                      // ✅ Buka detail produk, bukan halaman favorit lagi
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDetailScreen(product: product),
                        ),
                      );
                      _loadFavorites(); // update setelah balik
                    },
                  );
                },
              ),
            ),
    );
  }
}
