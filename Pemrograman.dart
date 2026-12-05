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
      title: 'Aplikasi Kalkulator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HalamanIdentitas(),
    );
  }
}

// =====================================
// HALAMAN PERTAMA: IDENTITAS MAHASISWA
// =====================================

class HalamanIdentitas extends StatelessWidget {
  const HalamanIdentitas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF673AB7), Color(0xFF311B92)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.calculate_rounded,
                    size: 90,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'APLIKASI KALKULATOR',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Fahira Natasya Anshar D0426309',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),

                  const SizedBox(height: 35),

                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: namaController,
                          decoration: const InputDecoration(
                            labelText: 'Nama Lengkap',
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: nimController,
                          decoration: const InputDecoration(
                            labelText: 'NIM',
                            prefixIcon: Icon(Icons.badge),
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: prodiController,
                          decoration: const InputDecoration(
                            labelText: 'Program Studi',
                            prefixIcon: Icon(Icons.school),
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF673AB7),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              if (namaController.text.isEmpty ||
                                  nimController.text.isEmpty ||
                                  prodiController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Lengkapi semua identitas!'),
                                  ),
                                );
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const HalamanKalkulator(),
                                  ),
                                );
                              }
                            },
                            child: const Text(
                              'MASUK KE KALKULATOR',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Dibuat menggunakan Flutter & Dart',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Controller identitas mahasiswa
final TextEditingController namaController = TextEditingController();

final TextEditingController nimController = TextEditingController();

final TextEditingController prodiController = TextEditingController();

// =====================================
// HALAMAN KEDUA: KALKULATOR
// =====================================

class HalamanKalkulator extends StatefulWidget {
  const HalamanKalkulator({super.key});

  @override
  State<HalamanKalkulator> createState() => _HalamanKalkulatorState();
}

class _HalamanKalkulatorState extends State<HalamanKalkulator> {
  String angka = '';
  String hasil = '0';

  void tombolDitekan(String nilai) {
    setState(() {
      if (nilai == 'C') {
        angka = '';
        hasil = '0';
      } else if (nilai == '⌫') {
        if (angka.isNotEmpty) {
          angka = angka.substring(0, angka.length - 1);
        }
      } else if (nilai == '=') {
        hitungHasil();
      } else {
        angka += nilai;
      }
    });
  }

  void hitungHasil() {
    try {
      String ekspresi = angka;

      ekspresi = ekspresi.replaceAll('×', '*');
      ekspresi = ekspresi.replaceAll('÷', '/');

      // Memisahkan angka dan operator
      final pola = RegExp(r'(\d+\.?\d*|[+\-*/])');
      final bagian = pola.allMatches(ekspresi).map((e) => e.group(0)!).toList();

      if (bagian.isEmpty) return;

      List<double> nilaiAngka = [];
      List<String> operator = [];

      for (int i = 0; i < bagian.length; i++) {
        if (i % 2 == 0) {
          nilaiAngka.add(double.parse(bagian[i]));
        } else {
          operator.add(bagian[i]);
        }
      }

      // Menghitung perkalian dan pembagian terlebih dahulu
      for (int i = 0; i < operator.length;) {
        if (operator[i] == '*' || operator[i] == '/') {
          double a = nilaiAngka[i];
          double b = nilaiAngka[i + 1];

          if (operator[i] == '/' && b == 0) {
            hasil = 'Tidak bisa dibagi 0';
            return;
          }

          double hasilOperasi = operator[i] == '*' ? a * b : a / b;

          nilaiAngka[i] = hasilOperasi;
          nilaiAngka.removeAt(i + 1);
          operator.removeAt(i);
        } else {
          i++;
        }
      }

      // Menghitung penjumlahan dan pengurangan
      double total = nilaiAngka[0];

      for (int i = 0; i < operator.length; i++) {
        if (operator[i] == '+') {
          total += nilaiAngka[i + 1];
        } else {
          total -= nilaiAngka[i + 1];
        }
      }

      hasil = total == total.roundToDouble()
          ? total.toInt().toString()
          : total.toString();
    } catch (e) {
      hasil = 'Error';
    }
  }

  Widget tombol(String nilai) {
    bool operator = ['+', '-', '×', '÷', '='].contains(nilai);

    bool khusus = ['C', '⌫'].contains(nilai);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: () => tombolDitekan(nilai),
          style: ElevatedButton.styleFrom(
            backgroundColor: operator
                ? Colors.deepPurple
                : khusus
                ? Colors.deepPurple.shade100
                : Colors.white,
            foregroundColor: operator ? Colors.white : Colors.black87,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Text(
            nilai,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F0FA),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text('Kalkulator'),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Identitas mahasiswa
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            color: Colors.deepPurple.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nama: ${namaController.text}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('NIM: ${nimController.text}'),
                Text('Program Studi: ${prodiController.text}'),
              ],
            ),
          ),

          // Layar kalkulator
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    angka.isEmpty ? '0' : angka,
                    style: const TextStyle(fontSize: 30, color: Colors.grey),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    hasil,
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Tombol kalkulator
          Expanded(
            flex: 4,
            child: Column(
              children: [
                Row(
                  children: [
                    tombol('C'),
                    tombol('⌫'),
                    tombol('÷'),
                    tombol('×'),
                  ],
                ),

                Row(
                  children: [
                    tombol('7'),
                    tombol('8'),
                    tombol('9'),
                    tombol('-'),
                  ],
                ),

                Row(
                  children: [
                    tombol('4'),
                    tombol('5'),
                    tombol('6'),
                    tombol('+'),
                  ],
                ),

                Row(
                  children: [
                    tombol('1'),
                    tombol('2'),
                    tombol('3'),
                    tombol('='),
                  ],
                ),

                Row(children: [tombol('0'), tombol('.')]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
