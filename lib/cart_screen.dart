import 'package:din_glow/models/product.dart';
import 'package:flutter/material.dart';
import 'cart_manager.dart';
import 'checkout_screen.dart'; // <— pastikan file ini ada

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required List cartItems, required Null Function(Product p1) onRemove});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang'),
        backgroundColor: Colors.pink[100],
      ),

      // ======== DAFTAR ITEM KERANJANG ========
      body: ValueListenableBuilder<List<CartItem>>(
        valueListenable: CartManager.items,
        builder: (context, cartItems, _) {
          if (cartItems.isEmpty) {
            return const Center(
              child: Text(
                'Keranjang kosong',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final item = cartItems[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Image.asset(item.product.image,
                      width: 50, height: 50, fit: BoxFit.cover),
                  title: Text(
                    item.product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Qty: ${item.qty} | Rp ${item.product.price.toStringAsFixed(0)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => CartManager.remove(item.product),
                  ),
                ),
              );
            },
          );
        },
      ),

      // ======== TOTAL + TOMBOL BELI SEKARANG ========
      bottomNavigationBar: ValueListenableBuilder<List<CartItem>>(
        valueListenable: CartManager.items,
        builder: (_, items, __) => Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Total: Rp ${CartManager.totalPrice().toStringAsFixed(0)}',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[300],
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: items.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CheckoutScreen(userAddress: '',),
                          ),
                        );
                      },
                child: const Text(
                  'Beli Sekarang',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
