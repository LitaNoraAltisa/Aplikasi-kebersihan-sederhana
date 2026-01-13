// storage_service.dart

import 'dart:convert'; // Wajib ada
import 'package:shared_preferences/shared_preferences.dart'; // <--- BARIS INI KRUSIAL
import 'report_model.dart'; // Pastikan path ke ReportModel benar

class StorageService {
  static const String key = "reports";

  Future<void> saveReports(List<ReportModel> reports) async {
    final prefs = await SharedPreferences.getInstance();
    final list = reports.map((r) => r.toJson()).toList();
    prefs.setString(key, jsonEncode(list));
  }

  Future<List<ReportModel>> loadReports() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    // BARIS KRUSIAL: Menghindari error jsonDecode pada data kosong
    if (data == null || data.isEmpty) { 
      return []; 
    }

    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((e) => ReportModel.fromJson(e)).toList();
  }
}