import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'dart:convert';

class AddNotePage extends StatefulWidget {
  const AddNotePage({Key? key}) : super(key: key);

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void saveNote() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Ambil list notes lama
    String? stored = prefs.getString('notes');
    List<Map<String, dynamic>> notes = [];

    if (stored != null) {
      notes = List<Map<String, dynamic>>.from(json.decode(stored));
    }

    // Note baru
    Map<String, dynamic> newNote = {
      'title': _titleController.text,
      'content': _contentController.text,
      'createdAt': DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now()),
    };

    // Tambahkan ke list
    notes.add(newNote);

    // Simpan kembali
    await prefs.setString('notes', json.encode(notes));

    // Notifikasi
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Note berhasil disimpan')));

    Navigator.pop(context); // kembali ke home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Note')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Judul Note',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: 'Masukkan judul note',
              ),
            ),

            const SizedBox(height: 16),
            const Text(
              'Isi Note',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _contentController,
              maxLines: 5,
              decoration: const InputDecoration(hintText: 'Masukkan isi note'),
            ),

            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: saveNote,
              child: const Text('Simpan Note'),
            ),
          ],
        ),
      ),
    );
  }
}
