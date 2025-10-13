import 'discount.dart';
import 'skincare.dart';
import 'makeup.dart';

/// =====================
/// SUPERCLASS PRODUCT
/// =====================
class Product {
  final String id; // id unik produk
  final String name; // nama produk
  final String description; // ringkasan deskripsi
  final double _price; // harga asli (private agar bisa dioverride)
  final String image; // path asset gambar
  final String category; // kategori umum (Skincare/Make Up)
  final String brand; // merek
  final String ingredients; // komposisi
  final String benefits; // manfaat utama
  final int stock; // stok tersedia

  // Tambahkan properti averageRating
  final double averageRating; // nilai rata-rata rating, misal 4.5

  Product({
    required this.id,
    required this.name,
    required this.description,
    required double price,
    required this.image,
    required this.category,
    required this.brand,
    required this.ingredients,
    required this.benefits,
    required this.stock,
    this.averageRating = 0, // default 0
  }) : _price = price;

  /// Getter harga normal (bisa dioverride oleh subclass seperti Discount)
  double get price => _price;

  static get allProducts => null;

  /// Memberikan pesan sesuai jenis produk
  String getCategoryMessage() {
    if (this is SkincareProduct) {
      return "Ini produk skincare yang cocok untuk perawatan kulit.";
    } else if (this is MakeUpProduct) {
      return "Ini produk make up untuk mempercantik tampilan.";
    } else if (this is Discount) {
      return "Produk ini sedang diskon spesial!";
    } else {
      return "Produk umum.";
    }
  }
}
