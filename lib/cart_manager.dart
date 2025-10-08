import 'package:flutter/foundation.dart';
import 'models/product.dart';

/// Item keranjang: menyimpan product & jumlahnya
class CartItem {
  final Product product;
  int qty;
  CartItem({required this.product, required this.qty});
}

/// Manager keranjang bersifat global (singleton)
class CartManager {
  /// Gunakan ValueNotifier agar UI otomatis rebuild
  static final ValueNotifier<List<CartItem>> items =
      ValueNotifier<List<CartItem>>([]);

  /// Tambah produk (jika sudah ada -> tambah qty)
  static void add(Product product, int quantity) {
    final list = List<CartItem>.from(items.value);
    final idx = list.indexWhere((c) => c.product.id == product.id);
    if (idx >= 0) {
      list[idx].qty += quantity;
    } else {
      list.add(CartItem(product: product, qty: quantity));
    }
    items.value = list; // trigger listener
  }

  /// Update qty (<=0 berarti hapus)
  static void updateQuantity(Product product, int qty) {
    final list = List<CartItem>.from(items.value);
    final idx = list.indexWhere((c) => c.product.id == product.id);
    if (idx >= 0) {
      if (qty <= 0) {
        list.removeAt(idx);
      } else {
        list[idx].qty = qty;
      }
      items.value = list;
    }
  }

  /// Hapus 1 item
  static void remove(Product product) {
    items.value = items.value.where((c) => c.product.id != product.id).toList();
  }

  /// Bersihkan seluruh keranjang
  static void clear() {
    items.value = [];
  }

  /// Hitung total harga
  static double totalPrice() {
    return items.value.fold<double>(
      0,
      (sum, it) => sum + (it.product.price * it.qty),
    );
  }

  /// Dapatkan struk lengkap dalam bentuk String
  static String getReceipt() {
    if (items.value.isEmpty) return 'Keranjang kosong.';

    String receipt = '';
    for (var item in items.value) {
      receipt +=
          '${item.product.name} x${item.qty} = ${item.qty * item.product.price} IDR\n';
    }
    receipt += '----------------------------\n';
    receipt += 'Total: ${totalPrice().toStringAsFixed(0)} IDR\n';
    return receipt;
  }
}
