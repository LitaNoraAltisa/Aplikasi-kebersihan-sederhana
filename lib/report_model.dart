class ReportModel {
  String lokasi;
  String deskripsi;

  ReportModel({
    required this.lokasi,
    required this.deskripsi,
  });

  Map<String, dynamic> toJson() => {
        'lokasi': lokasi,
        'deskripsi': deskripsi,
      };

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      lokasi: json['lokasi'],
      deskripsi: json['deskripsi'],
    );
  }
}