class Produk {
  final String id;
  final String nama;
  final int harga;
  final String deskripsi;
  final String? fotoUrl;
  final DateTime createdAt;

  Produk({
    required this.id,
    required this.nama,
    required this.harga,
    required this.deskripsi,
    this.fotoUrl,
    required this.createdAt,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      id: json['id'],
      nama: json['nama'],
      harga: json['harga'],
      deskripsi: json['deskripsi'] ?? '',
      fotoUrl: json['foto_url'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}