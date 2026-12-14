import 'package:flutter/material.dart';

void main() {
  runApp(const BintangKecilApp());
}

class BintangKecilApp extends StatelessWidget {
  const BintangKecilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perpustakaan Bintang Kecil',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF5F6FC),
      ),
      home: const LibraryApp(),
    );
  }
}

class Book {
  String title;
  String author;
  String category;
  int stock;
  IconData icon;
  Color color;
  bool favorite;

  Book({
    required this.title,
    required this.author,
    required this.category,
    required this.stock,
    required this.icon,
    required this.color,
    this.favorite = false,
  });
}

class Loan {
  Book book;
  String member;
  DateTime borrowDate;
  DateTime dueDate;
  DateTime? returnDate;

  Loan({
    required this.book,
    required this.member,
    required this.borrowDate,
    required this.dueDate,
    this.returnDate,
  });

  bool get returned => returnDate != null;
}

class LibraryApp extends StatefulWidget {
  const LibraryApp({super.key});

  @override
  State<LibraryApp> createState() => _LibraryAppState();
}

class _LibraryAppState extends State<LibraryApp> {
  bool loggedIn = false;
  bool isAdmin = false;
  String username = '';
  int page = 0;
  String search = '';

  final userController = TextEditingController();
  final passController = TextEditingController();

  final List<Book> books = [
    Book(
      title: 'Si Kancil dan Buaya',
      author: 'Cerita Rakyat',
      category: 'Dongeng',
      stock: 5,
      icon: Icons.auto_stories,
      color: Colors.orange,
    ),
    Book(
      title: 'Petualangan Bintang',
      author: 'Buku Anak',
      category: 'Petualangan',
      stock: 4,
      icon: Icons.star,
      color: Colors.indigo,
    ),
    Book(
      title: 'Dunia Hewan',
      author: 'Ensiklopedia',
      category: 'Pengetahuan',
      stock: 3,
      icon: Icons.pets,
      color: Colors.green,
    ),
    Book(
      title: 'Belajar Matematika',
      author: 'Tim Edukasi',
      category: 'Pendidikan',
      stock: 6,
      icon: Icons.calculate,
      color: Colors.blue,
    ),
    Book(
      title: 'Putri Pelangi',
      author: 'Cerita Anak',
      category: 'Dongeng',
      stock: 2,
      icon: Icons.palette,
      color: Colors.pink,
    ),
    Book(
      title: 'Planet dan Tata Surya',
      author: 'Buku Sains',
      category: 'Pengetahuan',
      stock: 3,
      icon: Icons.public,
      color: Colors.purple,
    ),
  ];

  final List<Loan> loans = [];

  int get totalLoans =>
      loans.where((l) => !l.returned).length;

  int get totalReturned =>
      loans.where((l) => l.returned).length;

  int get totalStock =>
      books.fold(0, (sum, book) => sum + book.stock);

  List<Loan> get myLoans =>
      loans.where((l) => l.member == username).toList();

  List<Book> get filteredBooks => books.where((book) {
    return book.title.toLowerCase().contains(
              search.toLowerCase()) ||
           book.author.toLowerCase().contains(
              search.toLowerCase()) ||
           book.category.toLowerCase().contains(
              search.toLowerCase());
  }).toList();

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void login() {
    final u = userController.text.trim();
    final p = passController.text;

    if (u == 'admin' && p == 'admin123') {
      setState(() {
        loggedIn = true;
        isAdmin = true;
        username = 'admin';
        page = 0;
      });
    } else if (u == 'anggota' && p == 'anggota123') {
      setState(() {
        loggedIn = true;
        isAdmin = false;
        username = 'anggota';
        page = 0;
      });
    } else {
      message('Username atau password salah!');
    }
  }

  void logout() {
    setState(() {
      loggedIn = false;
      username = '';
      page = 0;
      userController.clear();
      passController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!loggedIn) {
      return _loginPage();
    }

    final titles = [
      'Bintang Kecil',
      'Katalog Buku',
      'Peminjaman',
      'Riwayat',
      'Profil',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[page],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _buildPage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (index) {
          setState(() {
            page = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book),
            label: 'Buku',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_add_outlined),
            label: 'Pinjam',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  // LOGIN
  Widget _loginPage() {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Card(
            elevation: 5,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.indigo,
                    child: Icon(
                      Icons.menu_book,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Bintang Kecil',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                  const Text(
                    'Perpustakaan Digital',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 30),

                  TextField(
                    controller: userController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  TextField(
                    controller: passController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: login,
                      icon: const Icon(Icons.login),
                      label: const Text('LOGIN'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Divider(),
                  const Text(
                    'AKUN DEMO',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Admin: admin / admin123'),
                  const Text('Anggota: anggota / anggota123'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPage() {
    switch (page) {
      case 0:
        return _home();
      case 1:
        return _catalog();
      case 2:
        return _loanPage();
      case 3:
        return _historyPage();
      case 4:
        return _profilePage();
      default:
        return _home();
    }
  }

  // DASHBOARD
  Widget _home() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Halo, $username! 👋',
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          isAdmin
              ? 'Selamat datang di dashboard admin.'
              : 'Selamat membaca, Sahabat Buku!',
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.indigo, Colors.deepPurple],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.auto_stories,
                color: Colors.white,
                size: 45,
              ),
              SizedBox(height: 12),
              Text(
                'Perpustakaan Bintang Kecil',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Membaca hari ini, meraih mimpi esok!',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        Row(
          children: [
            _stat('Judul Buku', '${books.length}',
                Icons.menu_book, Colors.blue),
            const SizedBox(width: 10),
            _stat('Stok Buku', '$totalStock',
                Icons.library_books, Colors.green),
          ],
        ),
        const SizedBox(height: 10),

        Row(
          children: [
            _stat('Dipinjam', '$totalLoans',
                Icons.bookmark, Colors.orange),
            const SizedBox(width: 10),
            _stat('Dikembalikan', '$totalReturned',
                Icons.check_circle, Colors.teal),
          ],
        ),

        const SizedBox(height: 25),

        const Text(
          'Buku Pilihan 📚',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),

        ...books.take(3).map((book) => _bookCard(book)),
      ],
    );
  }

  Widget _stat(
      String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // KATALOG
  Widget _catalog() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Katalog Buku 📚',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),

        TextField(
          onChanged: (value) {
            setState(() {
              search = value;
            });
          },
          decoration: InputDecoration(
            hintText: 'Cari judul, penulis, kategori...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        if (isAdmin) ...[
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _addBook,
            icon: const Icon(Icons.add),
            label: const Text('Tambah Buku Baru'),
          ),
        ],

        const SizedBox(height: 15),

        ...filteredBooks.map((book) => _bookCard(book)),
      ],
    );
  }

  // KARTU BUKU
  Widget _bookCard(Book book) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 65,
              height: 90,
              decoration: BoxDecoration(
                color: book.color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                book.icon,
                size: 38,
                color: book.color,
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(book.author),
                  Text(
                    book.category,
                    style: TextStyle(color: book.color),
                  ),
                  Text(
                    book.stock > 0
                        ? 'Tersedia: ${book.stock}'
                        : 'Stok habis',
                    style: TextStyle(
                      color: book.stock > 0
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                  if (!isAdmin)
                    ElevatedButton(
                      onPressed: book.stock > 0
                          ? () => _borrow(book)
                          : null,
                      child: const Text('Pinjam'),
                    ),
                ],
              ),
            ),

            Column(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      book.favorite = !book.favorite;
                    });
                  },
                  icon: Icon(
                    book.favorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.pink,
                  ),
                ),
                if (isAdmin)
                  IconButton(
                    onPressed: () => _deleteBook(book),
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // PINJAM BUKU
  void _borrow(Book book) {
    if (book.stock <= 0) {
      message('Stok buku habis.');
      return;
    }

    final alreadyBorrowed = loans.any(
      (l) => l.member == username &&
          l.book == book &&
          !l.returned,
    );

    if (alreadyBorrowed) {
      message('Kamu masih meminjam buku ini.');
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Konfirmasi Peminjaman'),
          content: Text(
            'Anggota: $username\n'
            'Buku: ${book.title}\n'
            'Lama pinjam: 7 hari',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  book.stock--;
                  loans.add(
                    Loan(
                      book: book,
                      member: username,
                      borrowDate: DateTime.now(),
                      dueDate: DateTime.now().add(
                        const Duration(days: 7),
                      ),
                    ),
                  );
                });

                Navigator.pop(context);
                message('Buku berhasil dipinjam!');
              },
              child: const Text('Konfirmasi'),
            ),
          ],
        );
      },
    );
  }

  // PEMINJAMAN AKTIF
  Widget _loanPage() {
    final active = isAdmin
        ? loans.where((l) => !l.returned).toList()
        : myLoans.where((l) => !l.returned).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          isAdmin ? 'Semua Peminjaman' : 'Peminjaman Saya',
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),

        if (active.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(25),
              child: Text('Belum ada peminjaman aktif.'),
            ),
          ),

        ...active.map((loan) {
          return Card(
            child: ListTile(
              leading: Icon(
                Icons.menu_book,
                color: loan.book.color,
              ),
              title: Text(loan.book.title),
              subtitle: Text(
                'Anggota: ${loan.member}\n'
                'Pinjam: ${_date(loan.borrowDate)}\n'
                'Jatuh tempo: ${_date(loan.dueDate)}',
              ),
              isThreeLine: true,
              trailing: IconButton(
                tooltip: 'Kembalikan',
                icon: const Icon(
                  Icons.assignment_return,
                  color: Colors.green,
                ),
                onPressed: () => _returnBook(loan),
              ),
            ),
          );
        }),
      ],
    );
  }

  // PENGEMBALIAN
  void _returnBook(Loan loan) {
    setState(() {
      loan.returnDate = DateTime.now();
      loan.book.stock++;
    });

    message('Buku berhasil dikembalikan!');
  }

  // RIWAYAT
  Widget _historyPage() {
    final history = isAdmin
        ? loans
        : myLoans;

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'Riwayat Peminjaman 📋',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),

        if (history.isEmpty)
          const Center(
            child: Text('Riwayat masih kosong.'),
          ),

        ...history.reversed.map((loan) {
          return Card(
            child: ListTile(
              leading: Icon(
                loan.returned
                    ? Icons.check_circle
                    : Icons.bookmark,
                color: loan.returned
                    ? Colors.green
                    : Colors.orange,
              ),
              title: Text(loan.book.title),
              subtitle: Text(
                'Anggota: ${loan.member}\n'
                'Pinjam: ${_date(loan.borrowDate)}\n'
                'Status: ${loan.returned ? "Dikembalikan" : "Dipinjam"}',
              ),
              isThreeLine: true,
            ),
          );
        }),
      ],
    );
  }

  String _date(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // PROFIL
  Widget _profilePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        CircleAvatar(
          radius: 55,
          backgroundColor: Colors.indigo,
          child: Icon(
            isAdmin ? Icons.admin_panel_settings : Icons.person,
            size: 65,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),

        Center(
          child: Text(
            username,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Center(
          child: Text(
            isAdmin ? 'Administrator' : 'Anggota Perpustakaan',
            style: const TextStyle(color: Colors.grey),
          ),
        ),

        const SizedBox(height: 30),

        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Username'),
                subtitle: Text(username),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.badge),
                title: const Text('Status'),
                subtitle: Text(
                  isAdmin ? 'Admin' : 'Anggota',
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.menu_book),
                title: const Text('Peminjaman Aktif'),
                subtitle: Text(
                  '${isAdmin ? totalLoans : myLoans.where((l) => !l.returned).length} Buku',
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        ElevatedButton.icon(
          onPressed: logout,
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
          ),
        ),
      ],
    );
  }

  // TAMBAH BUKU ADMIN
  void _addBook() {
    final title = TextEditingController();
    final author = TextEditingController();
    final category = TextEditingController();
    final stock = TextEditingController(text: '3');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Buku Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: title,
                  decoration: const InputDecoration(
                    labelText: 'Judul Buku',
                  ),
                ),
                TextField(
                  controller: author,
                  decoration: const InputDecoration(
                    labelText: 'Penulis',
                  ),
                ),
                TextField(
                  controller: category,
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                  ),
                ),
                TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah Stok',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final qty = int.tryParse(stock.text) ?? -1;

                if (title.text.trim().isEmpty ||
                    author.text.trim().isEmpty ||
                    category.text.trim().isEmpty ||
                    qty < 0) {
                  message('Lengkapi data dengan benar.');
                  return;
                }

                setState(() {
                  books.add(
                    Book(
                      title: title.text.trim(),
                      author: author.text.trim(),
                      category: category.text.trim(),
                      stock: qty,
                      icon: Icons.menu_book,
                      color: Colors.teal,
                    ),
                  );
                });

                Navigator.pop(context);
                message('Buku berhasil ditambahkan!');
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  // HAPUS BUKU ADMIN
  void _deleteBook(Book book) {
    final active = loans.any(
      (l) => l.book == book && !l.returned,
    );

    if (active) {
      message('Buku sedang dipinjam, tidak dapat dihapus.');
      return;
    }

    setState(() {
      books.remove(book);
    });

    message('Buku berhasil dihapus.');
  }
}