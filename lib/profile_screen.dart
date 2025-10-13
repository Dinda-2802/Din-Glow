import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show File, Platform;
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'webview_screen.dart';
import 'main.dart';
import 'globals.dart';

class ProfileScreen extends StatefulWidget {
  final String username;

  const ProfileScreen({super.key, required this.username});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMode = isDarkMode.value; // ambil nilai awal dari global
  XFile? _imageFile;
  Uint8List? _webImage;

  final ImagePicker _picker = ImagePicker();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAddress();
  }

  Future<void> _loadAddress() async {
    final prefs = await SharedPreferences.getInstance();
    String alamat = prefs.getString('user_address') ??
        'Jl. Contoh No.123, Jakarta, Indonesia';
    setState(() {
      _addressController.text = alamat;
    });
  }

  Future<void> _saveAddress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_address', _addressController.text);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Alamat berhasil disimpan ✅')),
    );
  }

  Future<void> _pickImage() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked != null) {
        if (kIsWeb) {
          final bytes = await picked.readAsBytes();
          setState(() {
            _webImage = bytes;
            _imageFile = picked;
          });
        } else {
          setState(() {
            _imageFile = picked;
          });
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal mengambil gambar: $e")),
      );
    }
  }

  Future<String> _getDeviceInfo() async {
    if (kIsWeb) return "Browser: Info web tidak lengkap";
    try {
      final deviceInfoPlugin = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        return "Model: ${androidInfo.model}\nMerek: ${androidInfo.brand}\nAndroid: ${androidInfo.version.release}";
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        return "Model: ${iosInfo.utsname.machine}\niOS: ${iosInfo.systemVersion}";
      }
      return "Platform lain";
    } catch (e) {
      return "Gagal ambil info perangkat: $e";
    }
  }

  void _showDeviceInfo() async {
    final info = await _getDeviceInfo();
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Info Perangkat"),
        content: Text(info),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _isDarkMode ? Colors.grey[900] : Colors.white;
    final textColor = _isDarkMode ? Colors.white : Colors.black87;
    final iconColor = Colors.pink.shade300;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: iconColor,
        title: const Text("Profil"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.save, color: Colors.white),
            onPressed: _saveAddress,
            tooltip: "Simpan Alamat",
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.pinkAccent,
                foregroundImage: _webImage != null
                    ? MemoryImage(_webImage!) as ImageProvider
                    : (_imageFile != null && !kIsWeb)
                        ? FileImage(File(_imageFile!.path)) as ImageProvider
                        : null,
                child: (_webImage == null && _imageFile == null)
                    ? const Icon(Icons.camera_alt,
                        size: 30, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                "Hai, ${widget.username}",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor),
              ),
            ),
            const SizedBox(height: 20),

            // Alamat pengguna
            ListTile(
              leading: const Icon(Icons.home, color: Colors.pink),
              title: Text(
                "Alamat",
                style: TextStyle(color: textColor),
              ),
              subtitle: TextField(
                controller: _addressController,
                maxLines: 2,
                style: TextStyle(color: textColor), // <-- teks ikut tema
                decoration: InputDecoration(
                  hintText: 'Masukkan alamat lengkap Anda',
                  hintStyle: TextStyle(
                      color: _isDarkMode ? Colors.white54 : Colors.black38),
                  border: InputBorder.none,
                ),
                onChanged: (value) async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setString('user_address', value);
                },
              ),
            ),

            const Divider(),

            // Mode Gelap/Terang
            ListTile(
              leading: Icon(Icons.brightness_6, color: iconColor),
              title:
                  Text("Mode Gelap/Terang", style: TextStyle(color: textColor)),
              trailing: Switch(
                value: _isDarkMode,
                activeThumbColor: iconColor,
                onChanged: (val) {
                  setState(() => _isDarkMode = val);
                  isDarkMode.value = val; // <-- update global
                },
              ),
            ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.pink),
              title: Text("Pesanan Saya", style: TextStyle(color: textColor)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.pink),
              title: Text("Favorit", style: TextStyle(color: textColor)),
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.pink),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        "Fitur favorit hanya tersedia di halaman produk ❤️"),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.history, color: Colors.pink),
              title:
                  Text("Riwayat Belanja", style: TextStyle(color: textColor)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.help, color: Colors.pink),
              title: Text("Bantuan", style: TextStyle(color: textColor)),
            ),
            ListTile(
              leading: const Icon(Icons.phone_android, color: Colors.pink),
              title: Text("Info Perangkat", style: TextStyle(color: textColor)),
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.pink),
              onTap: _showDeviceInfo,
            ),
            ListTile(
              leading: const Icon(Icons.web, color: Colors.pink),
              title: Text("Syarat & Ketentuan",
                  style: TextStyle(color: textColor)),
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.pink),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WebViewScreen(
                      url: 'https://example.com/terms',
                      title: 'Syarat & Ketentuan',
                    ),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: Text("Logout", style: TextStyle(color: textColor)),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
