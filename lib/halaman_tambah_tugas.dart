import 'package:flutter/material.dart';
import 'package:flutter_application_test/halaman_tambah_tugas.dart';
import 'package:flutter_application_test/halaman_utama.dart';

class HalamanTambahTugas extends StatefulWidget {
  const HalamanTambahTugas({super.key});

  @override
  State<HalamanTambahTugas> createState() => _HalamanTambahTugasState();
}

class _HalamanTambahTugasState extends State<HalamanTambahTugas> {
  final _formKey = GlobalKey<FormState>();
  final _matkulController = TextEditingController();
  final _judulController = TextEditingController();

  double? _lat;
  double? _lng;
  bool _sedangAmbilLokasi = false;

  @override
  void dispose() {
    _matkulController.dispose();
    _judulController.dispose();
    super.dispose();
  }

  Future<void> _ambilLokasiLbs() async {
    setState(() {
      _sedangAmbilLokasi = true;
    });

    // Simulasi ambil koordinat LBS (bisa diganti Geolocator.getCurrentPosition())
    await Future.delayed(const Duration(milliseconds: 900));

    setState(() {
      _lat = -6.229728;
      _lng = 106.975571;
      _sedangAmbilLokasi = false;
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Titik koordinat lokasi (LBS) berhasil diambil')),
    );
  }

  void _simpanTugas() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final tugasBaru = {
      'matkul': _matkulController.text.trim(),
      'judul': _judulController.text.trim(),
      'selesai': false,
      'lat': _lat ?? -6.2088,
      'lng': _lng ?? 106.8456,
    };

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tugas baru berhasil ditambahkan')),
    );

    Navigator.pop(context, tugasBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text('Tambah Tugas Baru'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _matkulController,
                decoration: const InputDecoration(
                  labelText: 'Mata Kuliah',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Mata kuliah wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tugas tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _sedangAmbilLokasi ? null : _ambilLokasiLbs,
                icon: _sedangAmbilLokasi
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location),
                label: Text(
                  _sedangAmbilLokasi
                      ? 'Mengambil Koordinat...'
                      : (_lat != null && _lng != null
                          ? 'Lokasi LBS: $_lat, $_lng'
                          : 'Ambil Titik Koordinat Lokasi (LBS)'),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _simpanTugas,
                icon: const Icon(Icons.save),
                label: const Text('Simpan Tugas'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}