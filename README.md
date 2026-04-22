# PEMROGRAMAN MOBILE
## Jobsheet 5 – Flutter 2 Navigate Flutter
**Katalog Belanja Sepatu**

**Nama** : Sabrina Izzah Ramadhani
**NIM** : 244107060013
**Kelas** : SIB 2F 


## Praktikum 5: Membangun Navigasi di Flutter
Tujuan utama praktikum ini adalah mengimplementasikan sistem navigasi deklaratif menggunakan GoRouter serta membangun antarmuka pengguna (UI) yang kaya fitur dengan Hero Animation dan Dynamic Grid.


### 1. Navigasi Deklaratif (GoRouter)
Saya mengganti sistem navigasi `Navigator.push` standar dengan GoRouter. Hal ini mempermudah pengelolaan rute dan pengiriman data objek antar halaman.
* Path `/` Mengarah ke katalog utama.
* Path `/item`: Mengarah ke detail spesifik sepatu dengan parameter objek `extra`.

### 2. Pemodelan Data & Aset Lokal
Data produk dikelola melalui class model `Item` yang mencakup properti nama, harga, stok, rating, dan path gambar. Gambar sepatu disimpan secara lokal di folder `assets/` untuk menjamin kecepatan *loading* aplikasi.


## Fitur Antarmuka (UI)

### Katalog Utama (Home)
Menggunakan GridView.builder dengan desain *clean look*. 
* **Visual**: Setiap produk dibungkus dalam `Card` dengan `elevation` rendah untuk kesan modern.
* **Interaksi**: Menggunakan `InkWell` untuk memberikan *feedback* visual saat user menekan produk.
* **Identitas**: Footer statis ditambahkan di bagian bawah untuk menampilkan identitas pengembang.

**Preview Home:**
![Screenshot Home](img/1.png)

### Detail Produk (Detail)
Halaman detail dibangun untuk memberikan informasi mendalam kepada calon pembeli.
* **Hero Animation**: Sinkronisasi tag antara Home dan Detail membuat gambar sepatu seolah-olah "terbang" saat diklik.
* **Layouting**: Menggunakan `Stack` untuk tata letak gambar dan `SingleChildScrollView` agar konten tetap aman di berbagai ukuran layar.
* **Action**: Tombol "Beli Sekarang" diletakkan pada `bottomNavigationBar` agar selalu mudah dijangkau oleh ibu jari user.

**Preview Detail:**
![Screenshot Detail](img/2.png)