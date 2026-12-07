import 'package:material_ui/material_ui.dart';

// Titik masuk program: Dart selalu memulai dari fungsi main().
void main() {
  runApp(const HelloApp());
}

// Widget akar aplikasi. StatelessWidget = widget tanpa state yang berubah.
class HelloApp extends StatelessWidget {
  const HelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HelloPage(),
    );
  }
}

// Halaman utama: menampilkan Hello World, identitas, dan widget tambahan.
class HelloPage extends StatelessWidget {
  const HelloPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pemrograman Mobile'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FlutterLogo(size: 96),
            const SizedBox(height: 24),
            const Text(
              'Hello, World!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Nama : Zevan Irfandi Surbakti'),
            const Text('NIM : 4241250021'),
            const Text('Kelas : PSIK24C'),
            const SizedBox(height: 24),
            // Widget tambahan (syarat tugas): Icon + ElevatedButton
            const Icon(Icons.phone_android, size: 40, color: Colors.green),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halo dari Flutter!')),
                );
              },
              icon: const Icon(Icons.waving_hand),
              label: const Text('Sapa'),
            ),
          ],
        ),
      ),
    );
  }
}
