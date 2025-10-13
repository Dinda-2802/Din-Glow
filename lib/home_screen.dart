import 'package:din_glow/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'models/product.dart';
import 'cart_manager.dart';
import 'cart_screen.dart';
import 'package:badges/badges.dart' as badges;
import 'package:intl/intl.dart';
import 'globals.dart'; 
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
    _selectedCategory = widget.category;
    _initProducts();
    _applyFilter();
  }

  void _initProducts() {
    _allProducts = [
      // ==================== SKINCARE ====================
      Product(
        id: 'sk1',
        name: 'Facial Cleanser',
        description:
            'Pembersih wajah lembut yang membersihkan kotoran, minyak berlebih, dan makeup ringan tanpa membuat kulit kering.',
        price: 45000,
        image: 'assets/images/facial cleanser.png',
        category: 'Skincare',
        brand: 'GlowCare',
        ingredients: 'Aloe Vera, Glycerin, Chamomile Extract',
        benefits:
            'Membersihkan wajah, menenangkan kulit, menjaga kelembapan alami.',
        stock: 50,
        averageRating: 4.5,
      ),
      DiscountProduct(
        id: 'sk2',
        name: 'Serum',
        description:
            'Serum pencerah wajah yang membantu meratakan warna kulit, mengurangi noda hitam, dan meningkatkan kecerahan alami kulit.',
        price: 150000,
        image: 'assets/images/serum.png',
        discount: 20,
        category: 'Skincare',
        brand: 'BrightSkin',
        ingredients: 'Vitamin C, Niacinamide, Hyaluronic Acid',
        benefits: 'Mencerahkan kulit, melembapkan, dan mengurangi kemerahan.',
        stock: 30,
        averageRating: 4.7,
      ),
      Product(
        id: 'sk3',
        name: 'Toner',
        description:
            'Toner menyegarkan kulit, membantu mengangkat sisa kotoran dan makeup serta menyiapkan kulit untuk perawatan selanjutnya.',
        price: 35000,
        image: 'assets/images/toner.png',
        category: 'Skincare',
        brand: 'FreshTone',
        ingredients: 'Rose Water, Hyaluronic Acid, Witch Hazel',
        benefits:
            'Menyegarkan, melembapkan, menenangkan kulit, dan mengecilkan pori.',
        stock: 40,
        averageRating: 4.6,
      ),
      DiscountProduct(
        id: 'sk4',
        name: 'Sunscreen',
        description:
            'Tabir surya dengan SPF 50+ yang melindungi kulit dari sinar UVA/UVB, mencegah penuaan dini dan noda hitam akibat sinar matahari.',
        price: 75000,
        image: 'assets/images/sunscreen.png',
        discount: 15,
        category: 'Skincare',
        brand: 'SunShield',
        ingredients: 'Zinc Oxide, SPF 50, Aloe Vera Extract',
        benefits: 'Melindungi kulit, melembapkan, dan ringan di wajah.',
        stock: 25,
        averageRating: 4.8,
      ),
      Product(
        id: 'sk5',
        name: 'Moisturizer',
        description:
            'Pelembap wajah yang menjaga kelembapan kulit sepanjang hari, mencegah kulit kering dan kusam.',
        price: 85000,
        image: 'assets/images/moisturizer.png',
        category: 'Skincare',
        brand: 'HydraGlow',
        ingredients: 'Hyaluronic Acid, Shea Butter, Vitamin E',
        benefits:
            'Melembapkan, menenangkan, dan membuat kulit tampak sehat bercahaya.',
        stock: 35,
        averageRating: 4.6,
      ),
      // ==================== MAKE UP ====================
      Product(
        id: 'mu1',
        name: 'Lipstick',
        description:
            'Lipstick dengan warna natural yang melembapkan bibir sepanjang hari dan tahan lama.',
        price: 55000,
        image: 'assets/images/lipstick.png',
        category: 'Make Up',
        brand: 'ColorPop',
        ingredients: 'Vitamin E, Shea Butter, Beeswax',
        benefits:
            'Memberi warna natural, melembapkan bibir, dan nyaman digunakan.',
        stock: 60,
        averageRating: 4.5,
      ),
      Product(
        id: 'mu2',
        name: 'Foundation',
        description:
            'Foundation tahan lama dengan hasil akhir matte yang menyamarkan noda dan memberikan tampilan kulit flawless.',
        price: 120000,
        image: 'assets/images/foundation.png',
        category: 'Make Up',
        brand: 'FlawlessSkin',
        ingredients: 'Silica, Hyaluronic Acid, Dimethicone',
        benefits:
            'Menutupi noda, tahan lama, dan memberikan hasil kulit matte alami.',
        stock: 40,
        averageRating: 4.7,
      ),
      Product(
        id: 'mu3',
        name: 'Blush On',
        description:
            'Blush on dengan warna lembut yang memberikan rona alami pada pipi dan tahan lama.',
        price: 75000,
        image: 'assets/images/blush_on.png',
        category: 'Make Up',
        brand: 'GlowCheek',
        ingredients: 'Mineral Pigments, Vitamin E, Talc',
        benefits: 'Memberikan rona alami, tahan lama, dan ringan di kulit.',
        stock: 45,
        averageRating: 4.6,
      ),
      Product(
        id: 'mu4',
        name: 'Mascara',
        description:
            'Mascara waterproof untuk bulu mata lentik, tebal, dan tahan lama tanpa menggumpal.',
        price: 95000,
        image: 'assets/images/mascara.png',
        category: 'Make Up',
        brand: 'LashLift',
        ingredients: 'Beeswax, Castor Oil, Carnauba Wax',
        benefits:
            'Memanjangkan, melentikkan, dan memberi volume bulu mata secara instan.',
        stock: 35,
        averageRating: 4.7,
      ),
      Product(
        id: 'mu5',
        name: 'Eyeshadow Palette',
        description:
            'Palet eyeshadow dengan berbagai warna, mudah dibaurkan dan tahan lama untuk berbagai tampilan makeup.',
        price: 180000,
        image: 'assets/images/eyeshadow_palette.png',
        category: 'Make Up',
        brand: 'ColorFantasy',
        ingredients: 'Mineral Pigments, Vitamin E, Talc',
        benefits:
            'Mudah dibaurkan, pigmented, tahan lama, dan cocok untuk berbagai acara.',
        stock: 30,
        averageRating: 4.6,
      ),
    ];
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

    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode,
      builder: (context, dark, child) {
        final bgColor = dark ? Colors.grey[900] : Colors.white;
        final textColor = dark ? Colors.white : Colors.black87;
        final cardColor = dark ? Colors.grey[800] : Colors.white;
        final searchFillColor = dark ? Colors.grey[800] : Colors.white;

        return Scaffold(
          backgroundColor: bgColor,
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
                              cartItems: CartManager.items.value,
                              onRemove: (Product p1) {
                                CartManager.remove(p1);
                              },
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
                      style: TextStyle(color: textColor),
                      decoration: InputDecoration(
                        hintText: 'Cari produk...',
                        hintStyle: TextStyle(
                          color: dark ? Colors.grey[400] : Colors.grey,
                        ),
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: searchFillColor,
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
                        _selectedCategory =
                            index == 0 ? 'Skincare' : 'Make Up';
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
                      builder: (_) => ProductDetailScreen(product: p),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: dark
                            ? Colors.black54
                            : Colors.grey.shade300,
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
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: textColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      color: Colors.orange, size: 14),
                                  const SizedBox(width: 2),
                                  Text(
                                    p.averageRating.toStringAsFixed(1),
                                    style: TextStyle(
                                        fontSize: 12, color: textColor),
                                  ),
                                ],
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
                                style: TextStyle(fontSize: 12, color: textColor),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 36,
                            height: 36,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                backgroundColor: Colors.pink.shade300,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                minimumSize: Size.zero,
                              ),
                              onPressed: () => _addToCart(p),
                              child: const Icon(Icons.add_shopping_cart, size: 18),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Stok: ${p.stock}',
                            style: const TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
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
    double? averageRating,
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
          averageRating: averageRating ?? 0,
        );

  double get discount => _discount;

  set discount(double value) {
    if (value >= 0 && value <= 100) _discount = value;
  }

  @override
  double get price => super.price * (1 - _discount / 100);
}
