// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do Activity App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // In-memory list of todo items (keperluan tugas: tidak perlu database)
  final List<String> _todos = [];

  // Controller untuk input TextField di dialog
  final TextEditingController _textController = TextEditingController();

  // Fungsi untuk menampilkan dialog tambah data
  Future<void> _showAddDialog() async {
    _textController.clear();
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Kegiatan'),
          content: TextField(
            controller: _textController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Contoh: Belajar Flutter',
            ),
            onSubmitted: (_) => _saveNewTodo(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: _saveNewTodo,
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  // Simpan item baru ke dalam list dengan setState
  void _saveNewTodo() {
    final text = _textController.text.trim();
    if (text.isEmpty) {
      // optional: beri pesan, tapi tetap jangan tambahkan empty
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Tuliskan dulu kegiatannya')));
      return;
    }
    setState(() {
      _todos.add(text);
    });
    Navigator.of(context).pop(); // tutup dialog
  }

  // Hapus item dengan konfirmasi
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Kegiatan'),
          content: Text('Yakin mau hapus "${_todos[index]}" ?'),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Batal')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () {
                setState(() {
                  _todos.removeAt(index);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Item dihapus')));
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  // Optional: clear all (tidak diminta tapi sering berguna)
  void _clearAll() {
    if (_todos.isEmpty) return;
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus Semua'),
        content: const Text('Hapus semua kegiatan?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              setState(() => _todos.clear());
              Navigator.of(context).pop();
            },
            child: const Text('Hapus Semua'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do Activity'),
        actions: [
          IconButton(
            tooltip: 'Hapus semua',
            onPressed: _clearAll,
            icon: const Icon(Icons.delete_sweep),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: _todos.isEmpty ? _emptyState() : _buildListView(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
        tooltip: 'Tambah Kegiatan',
      ),
    );
  }

  // Tampilan saat list kosong
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.inbox, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text('Belum ada kegiatan', style: TextStyle(fontSize: 16, color: Colors.grey)),
          SizedBox(height: 6),
          Text('Tekan tombol + untuk menambahkan kegiatan', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ListView builder untuk menampilkan data
  Widget _buildListView() {
    return ListView.builder(
      itemCount: _todos.length,
      itemBuilder: (context, index) {
        final item = _todos[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(item),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // icon checkbox false/true (only UI)
                // we keep it simple: allow user to remove only
                IconButton(
                  onPressed: () => _confirmDelete(index),
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  tooltip: 'Hapus',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
