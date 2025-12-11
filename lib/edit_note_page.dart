import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class EditNotePage extends StatefulWidget {
  final Map<String, dynamic> note;
  final int index;

  const EditNotePage({super.key, required this.note, required this.index});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note['title']);
    _contentController = TextEditingController(text: widget.note['content']);
  }

  void saveEdit() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Ambil list lama
    String? stored = prefs.getString('notes');
    List<Map<String, dynamic>> notes =
        List<Map<String, dynamic>>.from(json.decode(stored!));

    // Update note lama sesuai index
    notes[widget.index] = {
      'title': _titleController.text,
      'content': _contentController.text,
      'createdAt': widget.note['createdAt'],
    };

    // Simpan kembali
    await prefs.setString('notes', json.encode(notes));

    // Notifikasi
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Note berhasil diubah')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Note")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Judul Note',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(hintText: "Edit judul"),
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
              decoration: const InputDecoration(hintText: "Edit deskripsi"),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: saveEdit,
              child: const Text("Simpan Perubahan"),
            )
          ],
        ),
      ),
    );
  }
}

