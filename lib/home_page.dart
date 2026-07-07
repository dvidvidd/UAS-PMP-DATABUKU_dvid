import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'form_buku_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Box bukuBox = Hive.box('bukuBox');

  void tampilPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void bukaHalamanTambah() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FormBukuPage(),
      ),
    );

    if (hasil != null) {
      setState(() {});
      tampilPesan(hasil);
    }
  }

  void bukaHalamanEdit(int index, Map dataBuku) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormBukuPage(
          index: index,
          dataLama: dataBuku,
        ),
      ),
    );

    if (hasil != null) {
      setState(() {});
      tampilPesan(hasil);
    }
  }

  void hapusData(int index) {
    bukuBox.deleteAt(index);

    setState(() {});

    tampilPesan('Data berhasil dihapus');
  }

  void konfirmasiHapus(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Data'),
          content: const Text('Yakin ingin menghapus data buku ini?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                hapusData(index);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Buku'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: Colors.deepPurple.shade200,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Daftar Buku',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.deepPurple.shade100,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: bukuBox.isEmpty
                    ? const Center(
                        child: Text(
                          'Belum ada data buku',
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        itemCount: bukuBox.length,
                        itemBuilder: (context, index) {
                          final dataBuku = Map.from(bukuBox.getAt(index));

                          return Card(
                            elevation: 2,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 6,
                            ),
                            child: ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.book),
                              ),
                              title: Text(
                                dataBuku['judul'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                'Penulis: ${dataBuku['penulis']}\n'
                                'Tahun: ${dataBuku['tahun']}\n'
                                'Catatan: ${dataBuku['catatan']}',
                              ),
                              isThreeLine: true,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      bukaHalamanEdit(index, dataBuku);
                                    },
                                    icon: const Icon(Icons.edit),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      konfirmasiHapus(index);
                                    },
                                    icon: const Icon(Icons.delete),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: bukaHalamanTambah,
        child: const Icon(Icons.add),
      ),
    );
  }
}