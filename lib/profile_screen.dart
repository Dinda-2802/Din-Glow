import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;
import 'webview_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String username;

  const ProfileScreen({super.key, required this.username});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMode = false;

  // Fungsi lama Info Perangkat yang sudah bekerja
  Future<String> _getDeviceInfo() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    try {
      if (kIsWeb) {
        final webInfo = await deviceInfoPlugin.webBrowserInfo;
        return "Browser: ${webInfo.userAgent ?? "Unknown"}";
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        return "Model: ${androidInfo.model}\nMerek: ${androidInfo.brand}\nAndroid: ${androidInfo.version.release}";
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        return "Model: ${iosInfo.utsname.machine}\niOS: ${iosInfo.systemVersion}";
      } else if (Platform.isWindows) {
        final windowsInfo = await deviceInfoPlugin.windowsInfo;
        return "Windows Device: ${windowsInfo.computerName}";
      } else if (Platform.isLinux) {
        final linuxInfo = await deviceInfoPlugin.linuxInfo;
        return "Linux Device: ${linuxInfo.prettyName}";
      } else if (Platform.isMacOS) {
        final macInfo = await deviceInfoPlugin.macOsInfo;
        return "Mac Device: ${macInfo.model}";
      } else {
        return "Platform tidak dikenal";
      }
    } catch (e) {
      return "Gagal ambil info: $e";
    }
  }

  void _showDeviceInfo() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        title: Text("Info Perangkat"),
        content: SizedBox(
          height: 50,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    );

    final info = await _getDeviceInfo();
    if (!mounted) return;
    Navigator.pop(context);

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
    final iconColor = Colors.pink.shade200;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode
          ? ThemeData.dark().copyWith(
              primaryColor: iconColor,
              scaffoldBackgroundColor: bgColor,
              appBarTheme: AppBarTheme(backgroundColor: Colors.pink.shade300),
            )
          : ThemeData.light().copyWith(
              primaryColor: iconColor,
              scaffoldBackgroundColor: bgColor,
              appBarTheme: AppBarTheme(backgroundColor: iconColor),
            ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Profil"),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            // Foto Profil
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage("assets/profile.png"),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                widget.username,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Toggle Mode Gelap/Terang di bawah foto profil
            ListTile(
              leading: Icon(Icons.brightness_6, color: iconColor),
              title: const Text("Mode Gelap/Terang"),
              trailing: Switch(
                value: _isDarkMode,
                activeColor: iconColor,
                onChanged: (val) {
                  setState(() {
                    _isDarkMode = val;
                  });
                },
              ),
            ),
            const Divider(height: 20, color: Colors.grey),
            // List Opsi
            ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.pink),
              title: const Text("Pesanan Saya"),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.pink),
              title: const Text("Favorit"),
            ),
            ListTile(
              leading: const Icon(Icons.history, color: Colors.pink),
              title: const Text("Riwayat Belanja"),
            ),
            ListTile(
              leading: const Icon(Icons.help, color: Colors.pink),
              title: const Text("Bantuan"),
            ),
            ListTile(
              leading: const Icon(Icons.phone_android, color: Colors.pink),
              title: const Text("Info Perangkat"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: _showDeviceInfo, // tetap pakai kode lama
            ),
            ListTile(
              leading: const Icon(Icons.web, color: Colors.pink),
              title: const Text("Syarat & Ketentuan"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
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
            const Divider(height: 40, color: Colors.grey),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
