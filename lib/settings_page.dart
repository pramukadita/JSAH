import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class SettingsPage extends StatefulWidget {
  final Function(bool) onThemeChanged;

  const SettingsPage({super.key, required this.onThemeChanged});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final box = GetStorage();

  bool notifEnabled = true;
  bool darkMode = false;
  bool autoRefresh = false;

  @override
  void initState() {
    super.initState();
    notifEnabled = box.read('notifEnabled') ?? true;
    darkMode = box.read('darkMode') ?? false;
    autoRefresh = box.read('autoRefresh') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Aktifkan Notifikasi'),
            subtitle: const Text('Izinkan aplikasi mengirim notifikasi'),
            value: notifEnabled,
            onChanged: (value) {
              setState(() => notifEnabled = value);
              box.write('notifEnabled', value);
            },
          ),
          SwitchListTile(
            title: const Text('Mode Gelap'),
            subtitle: const Text('Ubah tampilan aplikasi ke tema gelap'),
            value: darkMode,
            onChanged: (value) {
              setState(() => darkMode = value);
              box.write('darkMode', value);
              widget.onThemeChanged(value);
            },
          ),
          SwitchListTile(
            title: const Text('Refresh Otomatis'),
            subtitle: const Text('Aplikasi memperbarui data otomatis'),
            value: autoRefresh,
            onChanged: (value) {
              setState(() => autoRefresh = value);
              box.write('autoRefresh', value);
            },
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pengaturan berhasil disimpan!')),
                );
              },
              child: const Text('Simpan Pengaturan'),
            ),
          ),
        ],
      ),
    );
  }
}
