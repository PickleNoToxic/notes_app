import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  // Variabel baru untuk mengelola font
  String _fontFamily = 'Lato'; // Default font
  String get fontFamily => _fontFamily;

  ThemeProvider() {
    _loadThemePreference();
    _loadFontPreference(); // Muat preferensi font saat dimulai
  }

  // --- Logika Tema ---
  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool('isDarkMode');
    if (isDarkMode != null) {
      _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
      notifyListeners();
    }
  }

  Future<void> _saveThemePreference(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDarkMode);
  }

  void toggleTheme(bool isDarkMode) {
    _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    _saveThemePreference(isDarkMode);
    notifyListeners();
  }

  // --- Logika Font (BARU) ---
  Future<void> _loadFontPreference() async {
    final prefs = await SharedPreferences.getInstance();
    // Ambil font yang disimpan. Jika tidak ada, gunakan 'Lato'
    _fontFamily = prefs.getString('fontFamily') ?? 'Lato';
    notifyListeners(); // Tidak perlu notif jika load di awal, tapi tidak masalah
  }

  Future<void> _saveFontPreference(String fontName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fontFamily', fontName);
  }

  void changeFont(String fontName) {
    if (_fontFamily == fontName) return; // Tidak ada perubahan
    _fontFamily = fontName;
    _saveFontPreference(fontName);
    notifyListeners(); // Beri tahu UI untuk rebuild dengan font baru
  }
}
