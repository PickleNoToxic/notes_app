import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // Daftar font yang bisa dipilih
  final List<String> fontFamilies = const ['Lato', 'Roboto', 'Montserrat'];

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        // Cek brightness yang sedang aktif
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Pengaturan'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            // Menggunakan ListView agar bisa scroll jika ada banyak pengaturan
            child: ListView(
              children: [
                // Card untuk Pilihan Tema
                Card(
                  child: ListTile(
                    leading: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
                    title: const Text('Mode Gelap'),
                    trailing: Switch(
                      value: isDarkMode,
                      onChanged: (value) {
                        themeProvider.toggleTheme(value);
                      },
                    ),
                  ),
                ),
                
                const SizedBox(height: 16), // Spasi

                // Card untuk Pilihan Font (BARU)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.font_download),
                    title: const Text('Pilihan Font'),
                    trailing: DropdownButton<String>(
                      value: themeProvider.fontFamily,
                      icon: const Icon(Icons.arrow_drop_down),
                      underline: Container(), // Menghilangkan garis bawah
                      items: fontFamilies.map((String fontName) {
                        return DropdownMenuItem<String>(
                          value: fontName,
                          child: Text(fontName),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          themeProvider.changeFont(newValue);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
