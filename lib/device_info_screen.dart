import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoTile extends StatefulWidget {
  const DeviceInfoTile({super.key});

  @override
  State<DeviceInfoTile> createState() => _DeviceInfoTileState();
}

class _DeviceInfoTileState extends State<DeviceInfoTile> {
  String deviceInfo = "Sedang mengambil info...";

  @override
  void initState() {
    super.initState();
    _getDeviceInfo();
  }

  Future<void> _getDeviceInfo() async {
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    String info = "Tidak diketahui";

    try {
      if (kIsWeb) {
        var webInfo = await deviceInfoPlugin.webBrowserInfo;
        info = "${webInfo.browserName.name} | ${webInfo.userAgent}";
      } else if (Platform.isAndroid) {
        var androidInfo = await deviceInfoPlugin.androidInfo;
        info = "${androidInfo.manufacturer} ${androidInfo.model} "
            "(Android ${androidInfo.version.release})";
      } else if (Platform.isIOS) {
        var iosInfo = await deviceInfoPlugin.iosInfo;
        info = "${iosInfo.utsname.machine} (iOS ${iosInfo.systemVersion})";
      } else if (Platform.isWindows) {
        var windowsInfo = await deviceInfoPlugin.windowsInfo;
        info = "Windows ${windowsInfo.computerName}";
      } else if (Platform.isLinux) {
        var linuxInfo = await deviceInfoPlugin.linuxInfo;
        info = "Linux ${linuxInfo.prettyName}";
      } else if (Platform.isMacOS) {
        var macInfo = await deviceInfoPlugin.macOsInfo;
        info = "MacOS ${macInfo.model}";
      }
    } catch (e) {
      info = "Gagal ambil info: $e";
    }

    if (mounted) {
      setState(() {
        deviceInfo = info;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.phone_android),
      title: const Text("Info Perangkat"),
      subtitle: Text(deviceInfo, style: const TextStyle(fontSize: 12)),
    );
  }
}
