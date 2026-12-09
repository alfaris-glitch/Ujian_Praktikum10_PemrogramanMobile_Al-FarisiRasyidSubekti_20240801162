import 'package:flutter/material.dart';
import 'halaman_tambah_tugas.dart';
import 'halaman_detail.dart';

class HalamanUtama extends StatefulWidget {
  final String namaMahasiswa;
  final String nimMahasiswa;

  const HalamanUtama({
    super.key,
    required this.namaMahasiswa,
    required this.nimMahasiswa,
  });

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final _daftarTugas = [
    {
      'matkul': 'Pemrograman Mobile',
      'judul': 'GridView & Navigasi',
      'nominal': 50000,
      'selesai': false,
      'lat': -6.2088,
      'lng': 106.8456,
    },
    {
      'matkul': 'Kriptografi',
      'judul': 'Latihan Enkripsi',
      'nominal': 25000,
      'selesai': true,
      'lat': -6.2297,
      'lng': 106.9756,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text('Daftar Tugas Kuliah'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        onPressed: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const HalamanTambahTugas(),
            ),
          );

          if (hasil != null) {
            setState(() {
              _daftarTugas.add(hasil);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              color: Colors.indigo.shade50,
              child: ListTile(
                leading: const Icon(Icons.person, color: Colors.indigo),
                title: Text(widget.namaMahasiswa),
                subtitle: Text('NIM: ${widget.nimMahasiswa}'),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.05,
                ),
                itemCount: _daftarTugas.length,
                itemBuilder: (context, index) {
                  final tugas = _daftarTugas[index];
                  final matkul = tugas['matkul'].toString();
                  final judul = tugas['judul'].toString();
                  final selesai = tugas['selesai'] == true;

                  return Card(
                    color: selesai ? Colors.teal.shade50 : Colors.white,
                    child: InkWell(
                      onTap: () async {
                        final hasil = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HalamanDetail(data: tugas),
                          ),
                        );

                        if (hasil != null &&
                            hasil is Map &&
                            hasil['hapus'] == true) {
                          setState(() {
                            _daftarTugas.removeAt(index);
                          });
                        } else {
                          setState(() {});
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              matkul,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              judul,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                decoration: selesai
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  selesai
                                      ? Icons.check_circle
                                      : Icons.hourglass_bottom,
                                  size: 16,
                                  color: selesai
                                      ? Colors.teal
                                      : Colors.amber.shade800,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  selesai ? 'Completed' : 'Pending',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}