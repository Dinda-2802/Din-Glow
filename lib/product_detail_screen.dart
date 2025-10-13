import 'package:flutter/material.dart';
import 'package:din_glow/home_screen.dart';
import 'models/product.dart';
import 'models/discount.dart';
import 'cart_manager.dart';
import 'checkout_screen.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:getwidget/getwidget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Comment {
  String name;
  String text;

  Comment({required this.name, required this.text});
}

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  double _userRating = 0;
  bool _isLiked = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  final List<Comment> _comments = [];

  @override
  void initState() {
    super.initState();
    _loadLikeStatus();
  }

  Future<void> _loadLikeStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isLiked = prefs.getBool('liked_${widget.product.name}') ?? false;
    });
  }

  Future<void> _toggleLike() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _isLiked = !_isLiked;
    });

    await prefs.setBool('liked_${widget.product.name}', _isLiked);

    List<String> favorites = prefs.getStringList('favorite_products') ?? [];

    if (_isLiked) {
      if (!favorites.contains(widget.product.name)) {
        favorites.add(widget.product.name);
      }
    } else {
      favorites.remove(widget.product.name);
    }

    await prefs.setStringList('favorite_products', favorites);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isLiked
              ? "Produk ditambahkan ke favorit ❤️"
              : "Produk dihapus dari favorit",
        ),
      ),
    );
  }

  void _submitComment() {
    if (_nameController.text.isEmpty || _commentController.text.isEmpty) return;
    setState(() {
      _comments.add(
        Comment(name: _nameController.text, text: _commentController.text),
      );
      _nameController.clear();
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final bool isDiscount = product is DiscountProduct;
    final double price =
        isDiscount ? (product as DiscountProduct).price : product.price;
    final double? discountPercent =
        isDiscount ? (product as DiscountProduct).discount : null;

    final formatRupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar produk
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  product.image,
                  width: 260,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Nama produk + tombol like ❤️
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked ? Colors.pinkAccent : Colors.grey,
                    size: 28,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Harga dan Diskon
            Text(
              isDiscount && discountPercent != null
                  ? '${formatRupiah.format(price)} (Diskon ${discountPercent.toStringAsFixed(0)}%)'
                  : formatRupiah.format(product.price),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.pinkAccent,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            // Penilaian Produk
            Row(
              children: [
                const Text(
                  'Penilaian Produk:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.star, color: Colors.amber, size: 20),
                Text(
                  product.averageRating.toStringAsFixed(1),
                  style: const TextStyle(
                    color: Color.fromARGB(255, 13, 13, 13),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Tabs deskripsi, spesifikasi, komentar
            DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const TabBar(
                      labelColor: Colors.pinkAccent,
                      unselectedLabelColor: Color.fromARGB(255, 138, 130, 130),
                      indicatorColor: Colors.pinkAccent,
                      tabs: [
                        Tab(text: "Deskripsi"),
                        Tab(text: "Spesifikasi"),
                        Tab(text: "Komentar"),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 280,
                    child: TabBarView(
                      children: [
                        // Deskripsi
                        SingleChildScrollView(
                          padding: const EdgeInsets.all(10),
                          child: HtmlWidget("""
                            <p><b>Deskripsi:</b> ${product.description}</p>
                            <p><b>Brand:</b> ${product.brand}</p>
                            <p><b>Bahan:</b> ${product.ingredients}</p>
                            <p><b>Manfaat:</b> ${product.benefits}</p>
                          """),
                        ),
                        // Spesifikasi
                        SingleChildScrollView(
                          padding: const EdgeInsets.all(10),
                          child: HtmlWidget("""
                            <p><b>Kategori:</b> ${product.category}</p>
                            <p><b>Stock:</b> ${product.stock}</p>
                            <p><b>Harga:</b> ${formatRupiah.format(product.price)}</p>
                            ${isDiscount ? "<p><b>Diskon:</b> ${discountPercent!.toInt()}%</p>" : ""}
                          """),
                        ),
                        // Komentar
                        Column(
                          children: [
                            TextField(
                              controller: _nameController,
                              decoration: InputDecoration(
                                hintText: 'Nama Anda',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _commentController,
                              decoration: InputDecoration(
                                hintText: 'Tulis komentar...',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: _submitComment,
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color.fromARGB(255, 253, 109, 157)),
                              child: const Text('Kirim Komentar'),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: ListView.builder(
                                itemCount: _comments.length,
                                itemBuilder: (context, index) {
                                  final c = _comments[index];
                                  return Card(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: ListTile(
                                      leading: const Icon(Icons.comment),
                                      title: Text(c.name),
                                      subtitle: Text(c.text),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Rating produk
            const Text(
              'Beri Rating Produk:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            RatingBar(
              filledIcon: Icons.star,
              emptyIcon: Icons.star_border,
              initialRating: 0,
              maxRating: 5,
              size: 32,
              onRatingChanged: (rating) {
                setState(() => _userRating = rating);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('Anda memberi rating: $rating bintang ⭐')),
                );
              },
            ),
            const SizedBox(height: 20),

            // Jumlah + tombol beli/keranjang
            Row(
              children: [
                const Text('Jumlah', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed:
                      quantity > 1 ? () => setState(() => quantity--) : null,
                ),
                Text(quantity.toString(), style: const TextStyle(fontSize: 16)),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () {
                    if (quantity < product.stock) setState(() => quantity++);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Tombol beli sekarang & tambah keranjang
            Row(
              children: [
                Expanded(
                  child: GFButton(
                    onPressed: () async {
                      // Ambil alamat dari SharedPreferences atau default
                      final prefs = await SharedPreferences.getInstance();
                      String alamat = prefs.getString('user_address') ??
                          'Jl. Contoh No.123, Jakarta, Indonesia';

                      // Pindah ke CheckoutScreen dengan produk tunggal
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutScreen(
                            singleProduct: widget.product,
                            quantity: quantity,
                            userAddress: alamat,
                          ),
                        ),
                      );
                    },
                    text: "Beli Sekarang",
                    color: const Color.fromARGB(255, 253, 184, 81),
                    textColor: Colors.black,
                    size: GFSize.LARGE,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GFButton(
                    onPressed: () {
                      CartManager.add(product, quantity);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              '$quantity ${product.name} ditambahkan ke keranjang 🛒'),
                        ),
                      );
                    },
                    text: "Tambah ke Keranjang",
                    color: const Color.fromARGB(255, 249, 73, 132),
                    textColor: Colors.white,
                    size: GFSize.LARGE,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
