import 'package:flutter/material.dart';
import 'report_model.dart';
import 'storage_service.dart';
import 'add_report_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ReportModel> reports = [];
  final StorageService storage = StorageService();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await storage.loadReports();
    setState(() {
      reports = data;
    });
  }

  void deleteReport(int index) async {
    reports.removeAt(index);
    await storage.saveReports(reports);
    setState(() {});
  }

  void addReport(ReportModel report) async {
    reports.add(report);
    await storage.saveReports(reports);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Peduli Kebersihan'),
        backgroundColor: Colors.green,
      ),
      body: reports.isEmpty
          ? Center(child: Text('Belum ada laporan 😇'))
          : ListView.builder(
              itemCount: reports.length,
              itemBuilder: (context, index) {
                final report = reports[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  color: Colors.green[50],
                  child: ListTile(
                    title: Text(report.lokasi,
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(report.deskripsi),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteReport(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddReportPage()),
          );
          if (result != null && result is ReportModel) {
            addReport(result);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}