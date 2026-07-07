import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class FormBukuPage extends StatefulWidget {
  final int? index;
  final Map? dataLama;

  const FormBukuPage({
    super.key,
    this.index,
    this.dataLama,
  });

  @override
  State<FormBukuPage> createState() => _FormBukuPageState();
}

class _FormBukuPageState extends State<FormBukuPage> {
  final TextEditingController judulController = TextEditingController();
  final TextEditingController penulisController = TextEditingController();
  final TextEditingController tahunController = TextEditingController();
  final TextEditingController catatanController = TextEditingController();

  final Box bukuBox = Hive.box('bukuBox');

  @override
  void initState() {
    super.initState();

    if (widget.dataLama != null) {
      judulController.text = widget.dataLama!['judul'];
      penulisController.text = widget.dataLama!['penulis'];
      tahunController.text = widget.dataLama!['tahun'];
      catatanController.text = widget.dataLama!['catatan'];
    }
  }

  void simpanData() {
    String judul = judulController.text;
    String penulis = penulisController.text;
    String tahun = tahunController.text;
    String catatan = catatanController.text;

    if (judul.isEmpty || penulis.isEmpty || tahun.isEmpty || catatan.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua data harus diisi'),
        ),
      );
      return;
    }

    Map dataBuku = {
      'judul': judul,
      'penulis': penulis,
      'tahun': tahun,
      'catatan': catatan,
    };

    if (widget.index == null) {
      bukuBox.add(dataBuku);
      Navigator.pop(context, 'Data berhasil ditambahkan');
    } else {
      bukuBox.putAt(widget.index!, dataBuku);
      Navigator.pop(context, 'Data berhasil diupdate');
    }
  }

  @override
  void dispose() {
    judulController.dispose();
    penulisController.dispose();
    tahunController.dispose();
    catatanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool modeEdit = widget.index != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(modeEdit ? 'Edit Buku' : 'Tambah Buku'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Buku',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: penulisController,
              decoration: const InputDecoration(
                labelText: 'Penulis',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tahunController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tahun Terbit',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: catatanController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: simpanData,
                child: Text(modeEdit ? 'Update Data' : 'Simpan Data'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}