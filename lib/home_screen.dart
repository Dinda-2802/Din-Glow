import 'package:flutter/material.dart';
import 'models/product.dart';
import 'product_detail_screen.dart';
import 'cart_manager.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'package:badges/badges.dart' as badges;
import 'package:intl/intl.dart'; // <-- Tambahkan ini

class HomeScreen extends StatefulWidget {
  final String username;
  final String category;

  const HomeScreen({
    super.key,
    required this.username,
    required this.category,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<Product> _allProducts;
  late List<Product> _filteredProducts;
  String _selectedCategory = '';

  @override
  void initState() {
    super.initState();

    _allProducts = [
      // ==================== SKINCARE ====================
      Product(
        id: 'sk1',
        name: 'Facial Cleanser',
        description: 'Pembersih wajah lembut',
        price: 45000,
        image: 'assets/images/facial cleanser.png',
        category: 'Skincare',
        brand: 'GlowCare',
        ingredients: 'Aloe Vera, Glycerin',
        benefits: 'Membersihkan wajah tanpa membuat kering',
        stock: 50,
      ),
      DiscountProduct(
        id: 'sk2',
        name: 'Serum',
        description: 'Mencerahkan wajah',
        price: 150000,
        image: 'assets/images/serum.png',
        discount: 20,
        category: 'Skincare',
        brand: 'BrightSkin',
        ingredients: 'Vitamin C, Niacinamide',
        benefits: 'Mencerahkan kulit dan meratakan warna',
        stock: 30,
      ),
      Product(
        id: 'sk3',
        name: 'Toner',
        description: 'Menyegarkan kulit',
        price: 35000,
        image: 'assets/images/toner.png',
        category: 'Skincare',
        brand: 'FreshTone',
        ingredients: 'Rose Water, Hyaluronic Acid',
        benefits: 'Menyegarkan dan melembapkan kulit',
        stock: 40,
      ),
      Product(
        id: 'sk4',
        name: 'Moisturizer',
        description: 'Krim pelembap ringan',
        price: 65000,
        image: 'assets/images/moisturizer.png',
        category: 'Skincare',
        brand: 'HydraSoft',
        ingredients: 'Shea Butter, Ceramide',
        benefits: 'Melembapkan kulit sepanjang hari',
        stock: 35,
      ),
      DiscountProduct(
        id: 'sk5',
        name: 'Sunscreen',
        description: 'Perlindungan dari sinar UV',
        price: 75000,
        image: 'assets/images/sunscreen.png',
        discount: 15,
        category: 'Skincare',
        brand: 'SunShield',
        ingredients: 'Zinc Oxide, SPF 50',
        benefits: 'Melindungi kulit dari sinar UVA/UVB',
        stock: 25,
      ),

      // ==================== MAKE UP ====================
      Product(
        id: 'mu1',
        name: 'Lipstick',
        description: 'Lipstick warna natural',
        price: 55000,
        image: 'assets/images/lipstick.png',
        category: 'Make Up',
        brand: 'ColorPop',
        ingredients: 'Vitamin E, Shea Butter',
        benefits: 'Memberi warna natural dan melembapkan bibir',
        stock: 60,
      ),
      Product(
        id: 'mu2',
        name: 'Foundation',
        description: 'Foundation tahan lama',
        price: 120000,
        image: 'assets/images/foundation.png',
        category: 'Make Up',
        brand: 'FlawlessSkin',
        ingredients: 'Silica, Hyaluronic Acid',
        benefits: 'Memberikan hasil akhir matte tahan lama',
        stock: 40,
      ),
      Product(
        id: 'mu3',
        name: 'Blush On',
        description: 'Blush on warna lembut',
        price: 75000,
        image: 'assets/images/blush_on.png',
        category: 'Make Up',
        brand: 'GlowCheek',
        ingredients: 'Mineral Pigments, Vitamin E',
        benefits: 'Memberikan rona alami pada pipi',
        stock: 45,
      ),
      Product(
        id: 'mu4',
        name: 'Mascara',
        description: 'Mascara waterproof untuk bulu mata lentik',
        price: 95000,
        image: 'assets/images/mascara.png',
        category: 'Make Up',
        brand: 'LashLift',
        ingredients: 'Beeswax, Castor Oil',
        benefits: 'Memberi efek panjang dan lentik tahan lama',
        stock: 35,
      ),
      Product(
        id: 'mu5',
        name: 'Eyeshadow Palette',
        description: 'Palette eyeshadow 12 warna pilihan',
        price: 135000,
        image: 'assets/images/eyeshadow_palette.png',
        category: 'Make Up',
        brand: 'ColorArt',
        ingredients: 'Mica, Kaolin',
        benefits: 'Pilihan warna lengkap untuk berbagai look',
        stock: 20,
      ),
    ];

    _selectedCategory = widget.category;
    _applyFilter();
  }

  void _applyFilter() {
    final q = _searchController.text.toLowerCase();

    setState(() {
      _filteredProducts = _allProducts.where((p) {
        final matchCategory =
            _selectedCategory.isEmpty || p.category == _selectedCategory;
        final matchSearch = p.name.toLowerCase().contains(q) ||
            p.description.toLowerCase().contains(q);
        return matchCategory && matchSearch;
      }).toList();
    });
  }

  void _addToCart(Product product) {
    CartManager.add(product, 1);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} masuk keranjang')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formatRupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Selamat Datang, ${widget.username}'),
        backgroundColor: Colors.pink.shade200,
        actions: [
          ValueListenableBuilder<List<CartItem>>(
            valueListenable: CartManager.items,
            builder: (context, list, child) {
              return badges.Badge(
                position: badges.BadgePosition.topEnd(top: -4, end: -4),
                badgeContent: Text(
                  list.length.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                showBadge: list.isNotEmpty,
                child: IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(
                          cartItems: const [],
                          onRemove: (Product p1) {},
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(120),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => _applyFilter(),
                  decoration: InputDecoration(
                    hintText: 'Cari produk...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ToggleButtons(
                borderRadius: BorderRadius.circular(30),
                selectedColor: Colors.white,
                fillColor: Colors.pink,
                color: Colors.black87,
                isSelected: [
                  _selectedCategory == 'Skincare',
                  _selectedCategory == 'Make Up',
                ],
                onPressed: (index) {
                  setState(() {
                    _selectedCategory = index == 0 ? 'Skincare' : 'Make Up';
                    _applyFilter();
                  });
                },
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Skincare'),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Make Up'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _filteredProducts.length,
        itemBuilder: (context, index) {
          final p = _filteredProducts[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(product: p)),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                    child: Image.asset(
                      p.image,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          if (p is DiscountProduct)
                            Row(
                              children: [
                                Text(
                                  formatRupiah
                                      .format(p.price / (1 - p.discount / 100)),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  formatRupiah.format(p.price),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.pink,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.redAccent,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '${p.discount.toInt()}% OFF',
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 10),
                                  ),
                                ),
                              ],
                            )
                          else
                            Text(
                              formatRupiah.format(p.price),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.pink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          const SizedBox(height: 6),
                          Text(
                            p.description,
                            style: const TextStyle(fontSize: 12),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                          ),
                          onPressed: () => _addToCart(p),
                          child: const Icon(Icons.add_shopping_cart, size: 20),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Stok: ${p.stock}',
                          style:
                              const TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Produk dengan diskon
class DiscountProduct extends Product {
  double _discount;

  DiscountProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required String image,
    required double discount,
    required String category,
    required String brand,
    required String ingredients,
    required String benefits,
    required int stock,
  })  : _discount = discount,
        super(
          id: id,
          name: name,
          description: description,
          price: price,
          image: image,
          category: category,
          brand: brand,
          ingredients: ingredients,
          benefits: benefits,
          stock: stock,
        );

  double get discount => _discount;

  set discount(double value) {
    if (value >= 0 && value <= 100) _discount = value;
  }

  @override
  double get price => super.price * (1 - _discount / 100);
}
