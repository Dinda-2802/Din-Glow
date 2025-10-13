import 'package:flutter/material.dart';
import 'cart_manager.dart';
import 'models/product.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckoutScreen extends StatefulWidget {
  final Product? singleProduct;
  final int quantity;
  final String? userAddress;

  const CheckoutScreen({
    super.key,
    this.singleProduct,
    this.quantity = 1,
    this.userAddress,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String selectedShipping = 'Reguler';
  String selectedPayment = 'COD';
  String userAddress = 'Memuat alamat...';

  @override
  void initState() {
    super.initState();
    _loadAddress();
  }

  Future<void> _loadAddress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userAddress = prefs.getString('user_address') ??
          widget.userAddress ??
          'Alamat belum diatur';
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.singleProduct != null
        ? [CartItem(product: widget.singleProduct!, qty: widget.quantity)]
        : CartManager.items.value;

    final formatRupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    double subtotal =
        items.fold(0, (sum, item) => sum + item.product.price * item.qty);

    double shippingCost = selectedShipping == 'Reguler' ? 10000 : 20000;
    double total = subtotal + shippingCost;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent[200],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === ALAMAT ===
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Alamat Pengiriman',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      userAddress,
                      style: const TextStyle(fontSize: 14),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () async {
                          final prefs = await SharedPreferences.getInstance();
                          final controller =
                              TextEditingController(text: userAddress);
                          await showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('Ubah Alamat'),
                              content: TextField(
                                controller: controller,
                                decoration: const InputDecoration(
                                  hintText: 'Masukkan alamat baru',
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Batal'),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    await prefs.setString(
                                        'user_address', controller.text);
                                    setState(() {
                                      userAddress = controller.text;
                                    });
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Simpan'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text('Ubah'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // === PRODUK ===
              const Text(
                'Produk',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 6),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: items
                      .map((item) => ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                item.product.image,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(item.product.name),
                            subtitle: Text(
                                '${item.qty} x ${formatRupiah.format(item.product.price)}'),
                            trailing: Text(
                              formatRupiah
                                  .format(item.qty * item.product.price),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ))
                      .toList(),
                ),
              ),
              const SizedBox(height: 16),

              // === OPSI PENGIRIMAN ===
              const Text(
                'Opsi Pengiriman',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedShipping,
                    items: const [
                      DropdownMenuItem(
                          value: 'Reguler', child: Text('Reguler (Rp10.000)')),
                      DropdownMenuItem(
                          value: 'Express', child: Text('Express (Rp20.000)')),
                    ],
                    onChanged: (val) {
                      setState(() {
                        selectedShipping = val!;
                      });
                    },
                    isExpanded: true,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // === METODE PEMBAYARAN ===
              const Text(
                'Metode Pembayaran',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedPayment,
                    items: const [
                      DropdownMenuItem(
                          value: 'COD', child: Text('Cash on Delivery')),
                      DropdownMenuItem(
                          value: 'Transfer', child: Text('Transfer Bank')),
                      DropdownMenuItem(
                          value: 'E-Wallet',
                          child: Text('E-Wallet (Dana, OVO, Gopay)')),
                    ],
                    onChanged: (val) {
                      setState(() {
                        selectedPayment = val!;
                      });
                    },
                    isExpanded: true,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // === RINGKASAN HARGA ===
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.pink[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal'),
                        Text(formatRupiah.format(subtotal)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Ongkir'),
                        Text(formatRupiah.format(shippingCost)),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          formatRupiah.format(total),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // === KONFIRMASI PESANAN ===
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (widget.singleProduct == null) {
                      CartManager.clear();
                    }

                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Pesanan Berhasil'),
                        content: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Struk Pesanan',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              const Divider(),
                              ...items.map((item) => Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('${item.product.name} x${item.qty}'),
                                      Text(formatRupiah.format(
                                          item.product.price * item.qty)),
                                    ],
                                  )),
                              const Divider(),
                              Text('Alamat: $userAddress'),
                              Text('Pengiriman: $selectedShipping'),
                              Text('Metode: $selectedPayment'),
                              const Divider(),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Total',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  Text(
                                    formatRupiah.format(total),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context)
                                  .popUntil((route) => route.isFirst);
                            },
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent[200],
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Konfirmasi Pesanan',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
