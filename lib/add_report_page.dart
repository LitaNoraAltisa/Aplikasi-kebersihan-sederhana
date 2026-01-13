import 'package:flutter/material.dart';
import 'report_model.dart';

class AddReportPage extends StatefulWidget {
  @override
  State<AddReportPage> createState() => _AddReportPageState();
}

class _AddReportPageState extends State<AddReportPage> {
  final lokasiController = TextEditingController();
  final deskripsiController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Laporan'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: lokasiController,
              decoration: InputDecoration(
                labelText: 'Lokasi Area Kotor',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: deskripsiController,
              decoration: InputDecoration(
                labelText: 'Deskripsi Laporan',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (lokasiController.text.isNotEmpty &&
                    deskripsiController.text.isNotEmpty) {
                  final report = ReportModel(
                    lokasi: lokasiController.text,
                    deskripsi: deskripsiController.text,
                  );
                  Navigator.pop(context, report);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: Text('Simpan'),
            )
          ],
        ),
      ),
    );
  }
}