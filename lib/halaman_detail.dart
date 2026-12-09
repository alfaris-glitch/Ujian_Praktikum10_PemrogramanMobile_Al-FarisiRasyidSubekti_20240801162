import 'package:flutter/material.dart';

class HalamanDetail extends StatefulWidget {
  final Map<String, dynamic> data;

  const HalamanDetail({
    super.key,
    required this.data,
  });

  @override
  State<HalamanDetail> createState() => _HalamanDetailState();
}

class _HalamanDetailState extends State<HalamanDetail> {
  late bool _selesai;

  @override
  void initState() {
    super.initState();
    _selesai = widget.data['selesai'] == true;
  }

  void _ubahStatus() {
    setState(() {
      _selesai = !_selesai;
      widget.data['selesai'] = _selesai;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _selesai ? 'Status diubah menjadi Completed' : 'Status diubah menjadi Pending',
        ),
      ),
    );
  }

  void _hapusItem() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data dihapus')),
    );
    Navigator.pop(context, {'hapus': true});
  }

  @override
  Widget build(BuildContext context) {
    final namaTransaksi =
        (widget.data['judul'] ?? widget.data['nama_transaksi'] ?? '-').toString();
    final kategori = (widget.data['matkul'] ?? '-').toString();
    final nominal = (widget.data['nominal'] ?? 0).toString();
    final lat = (widget.data['lat'] ?? 0.0).toString();
    final lng = (widget.data['lng'] ?? 0.0).toString();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 63, 81, 181),
        foregroundColor: Colors.white,
        title: const Text('Detail Tugas'),
        actions: [
          IconButton(
            onPressed: _hapusItem,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      namaTransaksi,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Kategori / Matkul: $kategori'),
                    const SizedBox(height: 8),
                    Text(
                      'Nominal: Rp $nominal',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Koordinat Lokasi: $lat, $lng'),
                    const SizedBox(height: 8),
                    Text(
                      'Status: ${_selesai ? "Completed" : "Pending"}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _selesai ? Colors.teal : Colors.orange.shade800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              height: 44,
              child: ElevatedButton(
                onPressed: _ubahStatus,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 63, 81, 181),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  _selesai ? 'Tandai Pending' : 'Tandai Completed',
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context, widget.data),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}