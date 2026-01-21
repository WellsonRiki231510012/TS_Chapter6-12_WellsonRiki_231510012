# LAPORAN PROJECT FLUTTER CHAPTER DEMOS

## DAFTAR ISI

1. [BAB 1: LATAR BELAKANG MASALAH](#bab-1-latar-belakang-masalah)
2. [BAB 2: TEORI](#bab-2-teori)
3. [BAB 3: HASIL](#bab-3-hasil)

---

## BAB 1: LATAR BELAKANG MASALAH

### 1.1 Pendahuluan

Perkembangan teknologi mobile telah mengalami peningkatan yang sangat pesat dalam beberapa tahun terakhir. Flutter sebagai framework pengembangan aplikasi mobile yang dikembangkan oleh Google telah menjadi salah satu pilihan utama para pengembang aplikasi karena kemampuannya dalam membuat aplikasi cross-platform dengan kode tunggal.

### 1.2 Rumusan Masalah

Dalam proses pembelajaran pemrograman mobile menggunakan Flutter, mahasiswa sering menghadapi tantangan dalam memahami berbagai konsep dan komponen Flutter secara terstruktur. Beberapa masalah yang muncul antara lain:

1. **Kurangnya Contoh Implementasi yang Terstruktur** - Mahasiswa memerlukan referensi yang lengkap dan terorganisir untuk memahami berbagai aspek Flutter mulai dari dasar hingga lanjut.

2. **Kesulitan Memahami Widget Dasar** - Flutter memiliki ratusan widget yang tersedia, namun mahasiswa perlu memahami widget-widget fundamental yang sering digunakan dalam pengembangan aplikasi.

3. **Tantangan dalam Layout dan Responsivitas** - Membuat tata letak yang responsif untuk berbagai ukuran layar memerlukan pemahaman yang baik tentang konsep layout di Flutter.

4. **Integrasi API dan Persistensi Data** - Mahasiswa perlu memahami cara mengintegrasikan aplikasi dengan REST API dan menyimpan data secara lokal.

5. **Manajemen State yang Efektif** - Memahami berbagai pendekatan manajemen state dalam Flutter sangat penting untuk membangun aplikasi yang skalabel.

### 1.3 Tujuan Project

Project "Flutter Chapter Demos" dibuat dengan tujuan:

1. Menyediakan referensi pembelajaran yang terstruktur untuk konsep-konsep Flutter
2. Mendemonstrasikan penggunaan widget dasar dan lanjutan dalam Flutter
3. Menunjukkan implementasi layout yang responsif dan adaptif
4. Memberikan contoh integrasi REST API dan persistensi data
5. Mendemonstrasikan berbagai teknik manajemen state dalam Flutter

---

## BAB 2: TEORI

### 2.1 Flutter Framework

Flutter adalah framework UI open source yang dibuat oleh Google untuk membangun aplikasi mobile, web, dan desktop dari satu codebase. Flutter menggunakan bahasa pemrograman Dart dan menggunakan pendekatan deklaratif untuk membangun UI.

**Keunggulan Flutter:**
- **Hot Reload**: Perubahan kode dapat dilihat secara instan tanpa restart aplikasi
- **Cross-Platform**: Satu kode base dapat digunakan untuk Android, iOS, Web, dan Desktop
- **Native Performance**: Kompilasi ke native code untuk performa optimal
- **Beautiful UI**: Widget yang dapat dikustomisasi sepenuhnya

### 2.2 Widget dalam Flutter

Widget adalah komponen dasar dalam membangun UI di Flutter. Setiap elemen dalam Flutter adalah widget.

#### 2.2.1 Jenis Widget

1. **StatelessWidget** - Widget yang tidak memiliki state yang berubah-ubah
2. **StatefulWidget** - Widget yang memiliki state yang dapat berubah seiring waktu

#### 2.2.2 Widget Dasar (Chapter 6)

| Widget | Deskripsi |
|--------|-----------|
| **AlertDialog** | Dialog untuk menampilkan informasi penting atau meminta konfirmasi |
| **TextField** | Input field untuk memasukkan teks |
| **Image** | Menampilkan gambar dari berbagai sumber |
| **FutureBuilder** | Membangun widget berdasarkan Future (async operation) |
| **StreamBuilder** | Membangun widget berdasarkan Stream (real-time data) |
| **Placeholder** | Widget placeholder untuk layout yang belum selesai |

#### 2.2.3 Layout Widgets (Chapter 7)

| Widget | Deskripsi |
|--------|-----------|
| **Container** | Widget untuk mengatur padding, margin, decoration, dan constraints |
| **Padding** | Memberikan jarak (padding) pada child widget |
| **Row** | Menata child widget secara horizontal |
| **Column** | Menata child widget secara vertikal |
| **ListView** | Scrollable list dari widgets |

### 2.3 Responsive Design (Chapter 8)

Membuat UI yang responsif dalam Flutter melibatkan beberapa pendekatan:

1. **LayoutBuilder** - Widget yang memberikan informasi tentang constraint parent
2. **MediaQuery** - Memberikan informasi tentang ukuran layar dan orientasi
3. **Adaptive Widgets** - Widget yang menyesuaikan dengan platform tertentu

### 2.4 Material Design 3

Project ini menggunakan Material Design 3 (Material You) yang merupakan versi terbaru dari design system Google. Fitur utamanya:

- Dynamic color scheme
- Updated component shapes
- Improved typography
- Enhanced elevation and surface colors

### 2.5 Data Persistence (Chapter 11)

Persistensi data adalah menyimpan data secara lokal di device. Dalam project ini digunakan:

**SharedPreferences** - Menyimpan data sederhana dalam format key-value:
- Theme preferences
- User settings
- Visit counter
- Favorite books list

### 2.6 REST API Integration (Chapter 12)

REST (Representational State Transfer) adalah arsitektur API yang menggunakan HTTP request untuk melakukan operasi CRUD:

| Method | Operasi | Deskripsi |
|--------|---------|-----------|
| **GET** | Read | Mengambil data dari server |
| **POST** | Create | Membuat data baru |
| **PUT** | Update | Memperbarui data yang ada |
| **DELETE** | Delete | Menghapus data |

**Google Books API** - API publik yang digunakan untuk mencari informasi buku:
- Endpoint: `https://www.googleapis.com/books/v1/volumes`
- Parameters: `q` (query), `maxResults` (jumlah hasil)

### 2.7 State Management

Project ini mendemonstrasikan berbagai teknik manajemen state:

1. **setState()** - Metode dasar untuk memperbarui state lokal
2. **StatefulWidget** - Widget dengan state yang dapat berubah
3. **Async State** - Mengelola state untuk operasi asinkron (loading, error, success)

---

## BAB 3: HASIL

### 3.1 Implementasi Aplikasi

Project berhasil diimplementasikan dengan spesifikasi sebagai berikut:

**Informasi Project:**
- **Nama Project**: chapter_all
- **Deskripsi**: Flutter Chapter Demos - All Chapters Combined
- **Versi**: 1.0.0+1
- **Flutter SDK**: ^3.9.2
- **Dart SDK**: ^3.9.2

**Dependencies Utama:**
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  shared_preferences: ^2.0.6  # Data persistence
  http: ^1.2.2                 # REST API calls
```

### 3.2 Struktur Project

```
chapter_all/
├── lib/
│   ├── main.dart                    # Entry point
│   ├── app.dart                     # App configuration
│   └── screens/
│       ├── home_screen.dart         # Main navigation
│       ├── chapter6/               # Widgets Demo
│       │   ├── chapter6_screen.dart
│       │   └── widgets.dart
│       ├── chapter7/               # Layouts Demo
│       │   └── chapter7_screen.dart
│       ├── chapter8/               # Responsive UI
│       │   └── chapter8_screen.dart
│       ├── chapter9/               # BooksApp UI
│       │   ├── chapter9_screen.dart
│       │   ├── books_home_page.dart
│       │   ├── books_listing.dart
│       │   └── book_card.dart
│       ├── chapter10/              # Themes & Styling
│       │   ├── chapter10_screen.dart
│       │   └── theme_data.dart
│       ├── chapter11/              # Data Persistence
│       │   ├── chapter11_screen.dart
│       │   ├── data_persistence_screen.dart
│       │   └── theme_data.dart
│       └── chapter12/              # REST API
│           ├── chapter12_screen.dart
│           ├── rest_api_screen.dart
│           └── models.dart
└── pubspec.yaml                    # Dependencies config
```

### 3.3 Fitur yang Diimplementasikan

#### 3.3.1 Chapter 6: Flutter Widgets

**Widget yang Didemonstrasikan:**

| Widget | Implementasi |
|--------|--------------|
| AlertDialog | Material & Cupertino style dialogs |
| TextField | Input field dengan validasi |
| Image | Network image loading |
| FutureBuilder | Demo async data loading |
| StreamBuilder | Demo stream data |
| Placeholder | Layout placeholder widget |

**Fitur:**
- Interactive demo untuk setiap widget
- Dialog-based presentation
- Material 3 design

#### 3.3.2 Chapter 7: Flutter Layouts

**Layout yang Didemonstrasikan:**

| Layout | Deskripsi |
|--------|----------|
| Container | Box dengan decoration dan constraints |
| Padding | Spacing dengan widget padding |
| Row | Horizontal arrangement |
| Column | Vertical arrangement |
| ListView | Scrollable list dengan berbagai tipe |

**Fitur:**
- Visual examples untuk setiap layout
- Code snippet reference
- Interactive demos

#### 3.3.3 Chapter 8: Responsive Interfaces

**Pendekatan Responsif:**

| Teknik | Implementasi |
|--------|--------------|
| LayoutBuilder | Adaptive layout berdasarkan constraints |
| MediaQuery | Screen size dan orientation detection |
| Responsive Widgets | Widgets yang menyesuaikan ukuran layar |

**Fitur:**
- Demo responsive layout
- Breakpoint handling
- Cross-platform compatibility

#### 3.3.4 Chapter 9: BooksApp UI

Aplikasi lengkap untuk manajemen perpustakaan buku dengan fitur:

| Fitur | Deskripsi |
|-------|-----------|
| **Search** | Pencarian buku berdasarkan judul dan penulis |
| **Category Filter** | Filter berdasarkan kategori dengan FilterChip |
| **Book Cards** | Kartu buku dengan rating, penulis, tahun |
| **Details Dialog** | Dialog detail buku lengkap |
| **FAB** | Floating action button untuk tambah buku |

**State Management:**
- StatefulWidget dengan setState()
- Search query state
- Category filter state

#### 3.3.5 Chapter 10: Themes & Styling

Fitur theming yang diimplementasikan:

| Fitur | Implementasi |
|-------|--------------|
| Theme Switching | Toggle antara light/dark theme |
| Material 3 | Menggunakan design system terbaru |
| Color Schemes | Custom color configuration |
| Consistent Styling | Theme applied ke seluruh app |

#### 3.3.6 Chapter 11: Data Persistence

Implementasi persistensi data menggunakan SharedPreferences:

| Data | Tipe | Deskripsi |
|------|------|-----------|
| Theme | String | Menyimpan preferensi tema |
| User Name | String | Nama pengguna |
| Visit Count | Integer | Counter kunjungan |
| Notifications | Boolean | Preferensi notifikasi |
| Favorite Books | String List | Daftar buku favorit |

**Fitur:**
- Async data loading
- Real-time save
- Data persistence across sessions
- Clear data functionality

#### 3.3.7 Chapter 12: REST API Integration

Implementasi lengkap REST API:

| Komponen | Implementasi |
|----------|--------------|
| HTTP Methods | GET, POST, PUT, DELETE simulation |
| Mock Data | Realistic data dengan delay |
| Error Handling | Try-catch dengan user feedback |
| Google Books API | Real API integration |
| JSON Parsing | Custom model classes |

**Model Data:**
```dart
class Post {
  final int id;
  final String title;
  final String body;
  final int userId;
}

class User {
  final int id;
  final String name;
  final String email;
  final String username;
  final String website;
}

class Volume {
  final String id;
  final VolumeInfo volumeInfo;
}

class VolumeInfo {
  final String? title;
  final List<String>? authors;
  final String? publisher;
  final String? publishedDate;
  final double? averageRating;
  final ImageLinks? imageLinks;
}
```

**Fitur Google Books API:**
- Search functionality
- Display book covers
- Author information
- Publisher and date
- Rating display

### 3.4 Implementasi Teknis

#### 3.4.1 Navigation Pattern

```dart
// Drawer Navigation
Drawer(
  child: ListView(
    children: [
      DrawerHeader(decoration: ...),
      ListTile(title: 'Chapter 6', onTap: ...),
      ListTile(title: 'Chapter 7', onTap: ...),
      // ... other chapters
    ],
  ),
)

// MaterialPageRoute
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => ChapterScreen()),
);
```

#### 3.4.2 State Management Pattern

```dart
// StatefulWidget Pattern
class _MyWidgetState extends State<MyWidget> {
  String _data = '';
  bool _isLoading = false;

  void _updateData() {
    setState(() {
      _data = 'New Data';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ...;
  }
}
```

#### 3.4.3 API Call Pattern

```dart
Future<void> _fetchData() async {
  setState(() => _isLoading = true);

  try {
    final response = await http.get(Uri.parse('https://api.example.com/data'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _items = parseData(data);
        _isLoading = false;
      });
    }
  } catch (e) {
    setState(() {
      _error = e.toString();
      _isLoading = false;
    });
  }
}
```

#### 3.4.4 Data Persistence Pattern

```dart
// Save Data
final prefs = await SharedPreferences.getInstance();
await prefs.setString('key', 'value');
await prefs.setInt('counter', 10);

// Load Data
final String value = prefs.getString('key') ?? 'default';
final int counter = prefs.getInt('counter') ?? 0;
```

### 3.5 Screenshot Hasil (Deskripsi)

**Home Screen:**
- Grid layout dengan 7 kartu chapter
- Drawer navigation
- Material 3 design dengan blue theme
- Gradient backgrounds untuk setiap chapter card

**Chapter Screens:**
- Setiap chapter memiliki warna theme yang berbeda
- Informasi deskriptif dan contoh implementasi
- Interactive demos dan buttons
- Response cards untuk feedback

**BooksApp (Chapter 9):**
- Search bar di bagian atas
- Filter chips untuk kategori
- Grid/list view buku dengan cover images
- Detail dialog dengan informasi lengkap

**REST API Demo (Chapter 12):**
- Tombol untuk setiap HTTP method
- Response display area
- Mock data cards (Posts & Users)
- Google Books search dengan real results
- Book list dengan thumbnails dan ratings

### 3.6 Kesimpulan

Project "Flutter Chapter Demos" berhasil diimplementasikan dengan mencakup:

1. ✅ **Widget Dasar** - AlertDialog, TextField, Image, FutureBuilder, StreamBuilder
2. ✅ **Layout Management** - Container, Padding, Row, Column, ListView
3. ✅ **Responsive Design** - LayoutBuilder, MediaQuery, adaptive layouts
4. ✅ **Complete Application** - BooksApp dengan search dan filter
5. ✅ **Theming** - Dynamic theme switching dengan Material 3
6. ✅ **Data Persistence** - SharedPreferences untuk local storage
7. ✅ **REST API** - HTTP methods dan Google Books API integration

**Pencapaian Teknis:**
- Clean code architecture
- Modular component structure
- Proper error handling
- Responsive UI untuk berbagai screen sizes
- Real API integration
- Complete state management examples

**Manfaat Pembelajaran:**
- Reference lengkap untuk pembelajaran Flutter
- Examples dari basic hingga advanced concepts
- Real-world implementation patterns
- Best practices dalam Flutter development
- Cross-platform compatibility

---

### DAFTAR PUSTAKA

1. Flutter Documentation. (2024). *Flutter Framework*. https://flutter.dev/docs
2. Google. (2024). *Material Design 3*. https://m3.material.io/
3. Google Books API. (2024). *Books API v1*. https://developers.google.com/books
4. Dart Programming Language. (2024). *Dart Language Guide*. https://dart.dev/guides
5. pub.dev. (2024). *shared_preferences package*. https://pub.dev/packages/shared_preferences
6. pub.dev. (2024). *http package*. https://pub.dev/packages/http

---

**Dokumen ini dibuat sebagai laporan project Flutter Chapter Demos**
**Tanggal**: 21 Januari 2026
