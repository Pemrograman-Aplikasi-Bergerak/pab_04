import 'package:material_ui/material_ui.dart';
import 'package:pab_04/profil_edit_example.dart';

import 'app_drawer.dart';
import 'profil_record.dart';
import 'profil_example.dart';

void main() => runApp(const MyAppExamples());
// void main() => runApp(const MyApp());

class MyAppExamples extends StatefulWidget {
  const MyAppExamples({super.key});

  @override
  State<MyAppExamples> createState() => _MyAppExamplesState();
}

class _MyAppExamplesState extends State<MyAppExamples> {
  ProfilRecord? _record;

  void onProfilChanged(ProfilRecord data) {
    _record = data;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PAB 03',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      // initialRoute: '/home',
      routes: {
        '/': (context) => const HomePage(),
        '/profil_example': (context) => ProfilExample(record: _record),
        '/profil_edit': (context) => ProfilEditExample(
          initialValue: _record,
          onChanged: onProfilChanged,
        ),
        // '/example_03': (context) => const Example03(),
        // '/example_04': (context) => const Example04(),
        // '/example_05': (context) => const Example05(),
        // '/example_06': (context) => const Example06(),
        // '/example_07': (context) => const Example07(),
        // '/example_08': (context) => const Example08(),
        // '/example_09': (context) => const Example09(),
        // '/example_10': (context) => const Example10(),
        // '/example_salam': (context) => const ExampleSalam(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      drawer: const AppDrawer(selectedIndex: 0),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('PAB Pertemuan 04', style: TextStyle(fontSize: 20)),
            Text(
              'Gunakan menu navigasi untuk melihat contoh',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class Example01 extends StatelessWidget {
  const Example01({super.key});

  String contohNama() {
    String nama = 'Andi';
    return nama;
  }

  int contohUmur() {
    var umur = 20;
    return umur;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example 01')),
      drawer: const AppDrawer(selectedIndex: 1),
      body: Center(
        child: Column(
          children: [
            Text('Nama ${contohNama()}'),
            Text('Umur ${contohUmur()}'),
          ],
        ),
      ),
    );
  }
}

class Example02 extends StatelessWidget {
  const Example02({super.key});

  int calcTotal() {
    int harga = 15000;
    int jumlah = 3;

    int total = harga * jumlah;
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 2),
      body: Center(child: Text('Total Rp ${calcTotal()}')),
    );
  }
}

class Example03 extends StatelessWidget {
  const Example03({super.key});

  bool isLulus() {
    int nilai = 75;
    bool lulus = nilai >= 60;
    return lulus;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 3),
      body: Center(child: Text('Lulus? ${isLulus()}')),
    );
  }
}

class Example04 extends StatelessWidget {
  const Example04({super.key});

  bool login() {
    bool usernameBenar = true;
    bool passwordBenar = true;
    bool loginBerhasil = usernameBenar && passwordBenar;
    return loginBerhasil;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 4),
      body: Center(child: Text('Login? ${login()}')),
    );
  }
}

class Example05 extends StatelessWidget {
  const Example05({super.key});

  final int nilai = 85;

  String isLulus() {
    int nilai = 75;

    if (nilai >= 60) {
      return 'Lulus';
    } else {
      return 'Tidak Lulus';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 5),
      body: Center(
        child: Column(
          children: [
            // Text('Lulus? ${isLulus()}'),
            Text(nilai >= 60 ? 'Lulus' : 'Tidak Lulus'),
          ],
        ),
      ),
    );
  }
}

class Example06 extends StatelessWidget {
  const Example06({super.key});

  String deskripsiStatus() {
    String status = 'aktif';
    final String deskripsi;

    switch (status) {
      case 'aktif':
        deskripsi = 'Akun aktif';
        break;

      case 'nonaktif':
        deskripsi = 'Akun tidak aktif';
        break;

      default:
        deskripsi = 'Status tidak diketahui';
    }

    return deskripsi;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 6),
      body: Center(child: Text('Status: ${deskripsiStatus()}')),
    );
  }
}

class Example07 extends StatelessWidget {
  const Example07({super.key});

  String deskripsiStatus() {
    String status = 'aktif';
    final String deskripsi;

    switch (status) {
      case 'aktif':
        deskripsi = 'Akun aktif';
        break;

      case 'nonaktif':
        deskripsi = 'Akun tidak aktif';
        break;

      default:
        deskripsi = 'Status tidak diketahui';
    }

    return deskripsi;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 7),
      body: Center(child: Text('Status: ${deskripsiStatus()}')),
    );
  }
}

class Example08 extends StatelessWidget {
  const Example08({super.key});

  int hasilFor() {
    int total = 0;
    for (int i = 1; i <= 5; i++) {
      total = total + i;
      // debugPrint('i: $i, total: $total');
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 8),
      body: Center(child: Text('Hasil: ${hasilFor()}')),
    );
  }
}

class Example09 extends StatelessWidget {
  const Example09({super.key});

  String hasilFor() {
    List<String> mahasiswa = ['Andi', 'Budi', 'Citra'];

    String lines = '';
    for (String nama in mahasiswa) {
      lines = '$lines$nama\n';
    }
    return lines;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 9),
      body: Center(child: Text(hasilFor())),
    );
  }
}

class Example10 extends StatelessWidget {
  const Example10({super.key});

  int hitungTotal(int harga, int jumlah) {
    return harga * jumlah;
  }

  String buatSalam(String nama) {
    return 'Halo, $nama!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings Page')),
      drawer: const AppDrawer(selectedIndex: 10),
      body: Center(
        child: Column(
          children: [
            Text('Total: Rp ${hitungTotal(15000, 3)}'),
            Text(buatSalam('Budi')),
          ],
        ),
      ),
    );
  }
}

class ExampleSalam extends StatefulWidget {
  const ExampleSalam({super.key});

  @override
  State<ExampleSalam> createState() => _ExampleSalamState();
}

class _ExampleSalamState extends State<ExampleSalam> {
  final namaController = TextEditingController();

  String hasil = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplikasi Salam')),
      drawer: const AppDrawer(selectedIndex: 11),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  hasil = 'Halo, ${namaController.text}!';
                });
              },
              child: const Text('Tampilkan'),
            ),

            const SizedBox(height: 16),

            Text(hasil),
          ],
        ),
      ),
    );
  }
}
