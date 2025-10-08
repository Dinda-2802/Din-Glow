import 'package:flutter/material.dart';
import 'package:din_glow/home_screen.dart';
import 'models/product.dart';
import 'models/discount.dart';
import 'cart_manager.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:getwidget/getwidget.dart';
import 'webview_screen.dart';
import 'package:intl/intl.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class Comment {
  String name;
  String text;

  Comment({required this.name, required this.text});
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  double _userRating = 0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  final List<Comment> _comments = [];
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _submitComment() {
    if (_nameController.text.isEmpty || _commentController.text.isEmpty) return;
    setState(() {
      _comments.add(
        Comment(name: _nameController.text, text: _commentController.text),
      );
      _nameController.clear();
      _commentController.clear();
      _scrollToBottom();
    });
  }

  void _openReviewWebView() {
    String reviewUrl =
        "https://www.tokopedia.com/search?st=product&q=${widget.product.name}";
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WebViewScreen(
          url: reviewUrl,
          title: "Review ${widget.product.name}",
        ),
      ),
    );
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
        title: Text(product.name),
        backgroundColor: Colors.pink.shade200,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        controller: _scrollController,
        child: LayoutBuilder(builder: (context, constraints) {
          // Gunakan Column di layar sempit untuk responsive
          if (constraints.maxWidth < 600) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ..._buildLeftColumn(),
                const SizedBox(height: 24),
                ..._buildRightColumn(
                    product, isDiscount, price, discountPercent, formatRupiah),
              ],
            );
          } else {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kolom Kiri: Gambar + Komentar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildLeftColumn(),
                ),
                const SizedBox(width: 24),
                // Kolom Kanan: Detail Produk & Tombol
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildRightColumn(product, isDiscount, price,
                        discountPercent, formatRupiah),
                  ),
                ),
              ],
            );
          }
        }),
      ),
    );
  }

  List<Widget> _buildLeftColumn() {
    final product = widget.product;
    return [
      SizedBox(
        width: 260,
        height: 300,
        child: Image.asset(
          product.image,
          fit: BoxFit.cover,
        ),
      ),
      const SizedBox(height: 16),
      const Text(
        'Komentar:',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      SizedBox(
        width: 220,
        child: TextField(
          controller: _nameController,
          decoration: InputDecoration(
            hintText: 'Nama Anda',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      SizedBox(
        width: 220,
        child: TextField(
          controller: _commentController,
          decoration: InputDecoration(
            hintText: 'Tulis komentar...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      SizedBox(
        width: 220,
        child: ElevatedButton(
          onPressed: _submitComment,
          child: const Text('Kirim Komentar'),
        ),
      ),
      const SizedBox(height: 12),
      SizedBox(
        width: 220,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _comments.length,
          itemBuilder: (context, index) {
            final c = _comments[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: const Icon(Icons.comment, size: 20),
                title: Text(c.name),
                subtitle: Text(c.text),
              ),
            );
          },
        ),
      ),
    ];
  }

  List<Widget> _buildRightColumn(Product product, bool isDiscount, double price,
      double? discountPercent, NumberFormat formatRupiah) {
    return [
      Text(
        product.name,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Text(
        isDiscount && discountPercent != null
            ? '${formatRupiah.format(price)} (Diskon ${discountPercent.toStringAsFixed(0)}%)'
            : formatRupiah.format(product.price),
        style: const TextStyle(fontSize: 18, color: Colors.deepOrange),
      ),
      const SizedBox(height: 12),
      HtmlWidget("""
        <p><b>Deskripsi:</b> ${product.description}</p>
        <p><b>Brand:</b> ${product.brand}</p>
        <p><b>Bahan:</b> ${product.ingredients}</p>
        <p><b>Manfaat:</b> ${product.benefits}</p>
        <p><b>Stock:</b> ${product.stock}</p>
      """),
      const Divider(height: 32),
      const Text(
        'Beri Rating Produk:',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
            SnackBar(content: Text('Anda memberi rating: $rating ⭐')),
          );
        },
      ),
      const Divider(height: 32),
      Row(
        children: [
          const Text('Jumlah', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: quantity > 1 ? () => setState(() => quantity--) : null,
          ),
          Text(quantity.toString(), style: const TextStyle(fontSize: 16)),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {
              if (quantity < product.stock) {
                setState(() => quantity++);
              }
            },
          ),
        ],
      ),
      const SizedBox(height: 20),
      Row(
        children: [
          Expanded(
            child: GFButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Beli $quantity ${product.name} sekarang! (Rating: $_userRating)'),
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
                        '$quantity ${product.name} ditambahkan ke keranjang (Rating: $_userRating)'),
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
      const SizedBox(height: 16),
      ElevatedButton.icon(
        icon: const Icon(Icons.rate_review),
        label: const Text('Lihat Review Produk'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pink.shade200,
        ),
        onPressed: _openReviewWebView,
      ),
    ];
  }
}
