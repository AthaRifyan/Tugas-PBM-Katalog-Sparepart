import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/produk.dart';

class SupabaseService {
  final _supabase = Supabase.instance.client;

  Future<List<Produk>> getProduk() async {
    final response = await _supabase
        .from('produk')
        .select()
        .order('created_at', ascending: false);
    return (response as List).map((e) => Produk.fromJson(e)).toList();
  }

  Future<String?> uploadFoto(Uint8List bytes, String fileExtension) async {
    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}.$fileExtension';

    await _supabase.storage
        .from('sparepart-images')
        .uploadBinary(fileName, bytes);

    final url = _supabase.storage
        .from('sparepart-images')
        .getPublicUrl(fileName);

    return url;
  }

  Future<void> tambahProduk({
    required String nama,
    required int harga,
    required String deskripsi,
    String? fotoUrl,
  }) async {
    await _supabase.from('produk').insert({
      'nama': nama,
      'harga': harga,
      'deskripsi': deskripsi,
      'foto_url': fotoUrl,
    });
  }

  Future<void> hapusProduk(String id) async {
    await _supabase.from('produk').delete().eq('id', id);
  }
}