import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wisata Pacitan',
      home: const HomePage(),
    );
  }
}

// =========================
// HALAMAN UTAMA
// =========================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wisata Pacitan"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'Pantai') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PantaiPage()),
                );
              } else if (value == 'Goa') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GoaPage()),
                );
              } else if (value == 'Sungai') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SungaiPage()),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Pantai',
                child: Text('Pantai'),
              ),
              const PopupMenuItem(
                value: 'Goa',
                child: Text('Goa'),
              ),
              const PopupMenuItem(
                value: 'Sungai',
                child: Text('Sungai'),
              ),
            ],
          )
        ],
      ),
      body: const Center(
        child: Text(
          "Selamat Datang di Pacitan",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

// =========================
// HALAMAN PANTAI
// =========================
class PantaiPage extends StatelessWidget {
  const PantaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wisata Pantai Pacitan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PantaiDetailPage()),
                );
              },
              child: Column(
                children: [
                  Container(
                    height: 100,
                    color: Colors.orange[200],
                    child: const Center(child: Icon(Icons.image, size: 50)),
                  ),
                  const SizedBox(height: 5),
                  const Text("Pantai Klayar"),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  height: 100,
                  color: Colors.orange[200],
                  child: const Center(child: Icon(Icons.image, size: 50)),
                ),
                const SizedBox(height: 5),
                const Text("Pantai Srau"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PantaiDetailPage extends StatelessWidget {
  const PantaiDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pantai Klayar"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 200,
              color: Colors.orange[200],
              child: const Center(child: Icon(Icons.image, size: 80)),
            ),
            const SizedBox(height: 20),
            const Text(
              "Pantai Klayar",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Pantai Klayar adalah salah satu pantai terkenal di Pacitan dengan pasir putih dan batu karang yang indah.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =========================
// HALAMAN GOA
// =========================
class GoaPage extends StatelessWidget {
  const GoaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wisata Goa Pacitan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GoaDetailPage()),
                );
              },
              child: Column(
                children: [
                  Container(
                    height: 100,
                    color: Colors.green[200],
                    child: const Center(child: Icon(Icons.image, size: 50)),
                  ),
                  const SizedBox(height: 5),
                  const Text("Goa Gong"),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  height: 100,
                  color: Colors.green[200],
                  child: const Center(child: Icon(Icons.image, size: 50)),
                ),
                const SizedBox(height: 5),
                const Text("Goa Tabuhan"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class GoaDetailPage extends StatelessWidget {
  const GoaDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Goa Gong"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 200,
              color: Colors.green[200],
              child: const Center(child: Icon(Icons.image, size: 80)),
            ),
            const SizedBox(height: 20),
            const Text(
              "Goa Gong",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Goa Gong dikenal sebagai goa terindah di Asia Tenggara dengan stalaktit dan stalagmit yang memukau.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// =========================
// HALAMAN SUNGAI
// =========================
class SungaiPage extends StatelessWidget {
  const SungaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wisata Sungai Pacitan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SungaiDetailPage()),
                );
              },
              child: Column(
                children: [
                  Container(
                    height: 100,
                    color: Colors.blueGrey[200],
                    child: const Center(child: Icon(Icons.image, size: 50)),
                  ),
                  const SizedBox(height: 5),
                  const Text("Sungai Maroon"),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  height: 100,
                  color: Colors.blueGrey[200],
                  child: const Center(child: Icon(Icons.image, size: 50)),
                ),
                const SizedBox(height: 5),
                const Text("Kali Cokel"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SungaiDetailPage extends StatelessWidget {
  const SungaiDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sungai Maroon"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 200,
              color: Colors.blueGrey[200],
              child: const Center(child: Icon(Icons.image, size: 80)),
            ),
            const SizedBox(height: 20),
            const Text(
              "Sungai Maroon",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Sungai Maroon adalah salah satu destinasi wisata air di Pacitan yang menenangkan dan indah.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}