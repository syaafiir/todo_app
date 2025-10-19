# 📱 To-Do Activity App

**Nama:** Muhammad Syafir  
**NIM:** 231012002  
**Mata Kuliah:** Pemrograman Mobile (Semester 5)  
**Status:** Individu  

---

## 🎯 Tema
**To-Do Activity App** — aplikasi sederhana berbasis Flutter untuk mencatat dan mengelola daftar kegiatan harian pengguna.

---

## 🧩 Deskripsi Singkat
Aplikasi ini dibuat menggunakan **Flutter (Dart)** sebagai latihan dasar pemrograman mobile.  
Tujuannya untuk memahami konsep *stateful widget*, *List*, dan *interaksi antar-widget* di Flutter.

**Fitur utama:**
- Menambah data baru ke dalam `List<String>` menggunakan `TextField` dan `AlertDialog`.
- Menampilkan daftar kegiatan di layar utama memakai `ListView.builder()` dan `Card`.
- Menghapus item dari daftar menggunakan ikon `delete`.

> Data bersifat **sementara (in-memory)** dan tidak disimpan ke database.

---

## ⚙️ Fitur Utama

| Fitur | Deskripsi |
|-------|------------|
| ➕ Tambah Data | Tombol `FloatingActionButton` membuka `AlertDialog` untuk menambahkan kegiatan baru |
| 📋 Tampilkan Daftar | Data ditampilkan di layar utama menggunakan `ListView.builder()` |
| 🗑️ Hapus Data | Tiap item punya ikon `delete` untuk menghapus data dari list |
| 🎨 Desain Antarmuka | Menggunakan widget dasar: `Scaffold`, `AppBar`, `Column`, `Row`, `Card`, `Text`, `IconButton` |

---

## 🧠 Logika & Struktur Program

### 📌 Variabel Utama
```dart
List<String> _todoList = [];


📌 Menambah Data
setState(() {
  _todoList.add(newItem);
});


Digunakan saat user menekan tombol Simpan pada dialog input.

📌 Menghapus Data
setState(() {
  _todoList.removeAt(index);
});


Dipanggil ketika user menekan ikon 🗑️ Delete.

📌 Menampilkan Daftar
ListView.builder(
  itemCount: _todoList.length,
  itemBuilder: (context, index) {
    return Card(
      child: ListTile(
        title: Text(_todoList[index]),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: Colors.red),
          onPressed: () => _hapusData(index),
        ),
      ),
    );
  },
);


Menampilkan setiap item kegiatan dalam tampilan kartu yang rapi.

🚀 Cara Menjalankan Aplikasi
Pastikan Flutter & Android SDK sudah terpasang.
Clone repository:

git clone https://github.com/<username>/todo_app.git
cd todo_app
flutter pub get

Jalankan aplikasi:
flutter run -d chrome

(bisa juga di emulator Android jika tersedia)


Dikerjakan sepenuhnya oleh:
Muhammad Syafir (2310120027)


Penjelasan Penggunaan List:

Flutter menyimpan semua data aktivitas di variabel List (_todoList).
Penambahan dan penghapusan dilakukan melalui fungsi setState() agar tampilan UI ikut ter-update otomatis.
Ini menunjukkan konsep Reactive UI pada Flutter — tampilan selalu menyesuaikan data terbaru.


Tools & Teknologi:

Flutter SDK: v3.35.6
Dart SDK: v3.9
Code Editor: Visual Studio Code
Testing Device: Browser (Chrome)
Platform: Windows 11


Catatan Pengembangan:

Data belum disimpan permanen (belum pakai database).
Untuk versi lanjut, bisa ditambahkan integrasi Hive / SQLite / Firestore.
UI bisa dikembangkan menggunakan ListTile atau Dismissible untuk efek swipe delete.


Kesimpulan:

Proyek ini menjadi latihan dasar yang memperkenalkan konsep:
Stateful Widget & State Management
Interaksi antar-widget menggunakan setState()
Penggunaan List untuk menyimpan data
UI sederhana dengan widget dasar Flutter