import 'package:dio/dio.dart';
import 'mahasiswa_model.dart';

class MahasiswaApi {
  final Dio dio;
  MahasiswaApi(this.dio);

  Future<List<Mahasiswa>> fetchAll() async {
    final res = await dio.get(
      '/mahasiswa',
      queryParameters: {'select': '*', 'order': 'created_at.desc'},
    );

    final list = (res.data as List).cast<Map<String, dynamic>>();
    return list.map(Mahasiswa.fromJson).toList();
  }

  Future<Mahasiswa> fetchById(String id) async {
    final res = await dio.get(
      '/mahasiswa',
      queryParameters: {'select': '*', 'id': 'eq.$id'},
    );

    final list = (res.data as List).cast<Map<String, dynamic>>();
    if (list.isEmpty) throw Exception('Data tidak ditemukan');
    return Mahasiswa.fromJson(list.first);
  }

  Future<void> create(Mahasiswa mhs) async {
    await dio.post(
      '/mahasiswa',
      data: mhs.toJson(),
      options: Options(headers: {'Prefer': 'return=minimal'}),
    );
  }

  Future<void> update(String id, Mahasiswa mhs) async {
    await dio.patch(
      '/mahasiswa',
      queryParameters: {'id': 'eq.$id'},
      data: mhs.toJson(),
      options: Options(headers: {'Prefer': 'return=minimal'}),
    );
  }

  Future<void> delete(String id) async {
    await dio.delete('/mahasiswa', queryParameters: {'id': 'eq.$id'});
  }
}
