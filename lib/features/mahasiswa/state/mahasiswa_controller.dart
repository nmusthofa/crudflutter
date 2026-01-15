import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/dio_provider.dart';
import '../data/mahasiswa_api.dart';
import '../data/mahasiswa_model.dart';

final dioProvider = Provider((ref) => buildDio());
final mahasiswaApiProvider =
    Provider((ref) => MahasiswaApi(ref.watch(dioProvider)));

final mahasiswaListProvider =
    AsyncNotifierProvider<MahasiswaListController, List<Mahasiswa>>(
  MahasiswaListController.new,
);

class MahasiswaListController extends AsyncNotifier<List<Mahasiswa>> {
  @override
  Future<List<Mahasiswa>> build() async {
    return ref.watch(mahasiswaApiProvider).fetchAll();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state =
        await AsyncValue.guard(() => ref.read(mahasiswaApiProvider).fetchAll());
  }

  Future<void> add({
    required String nim,
    required String nama,
    required String prodi,
    required int angkatan,
  }) async {
    await ref.read(mahasiswaApiProvider).create(
          Mahasiswa(
              id: '', nim: nim, nama: nama, prodi: prodi, angkatan: angkatan),
        );
    await refresh();
  }

  Future<void> edit({
    required String id,
    required String nim,
    required String nama,
    required String prodi,
    required int angkatan,
  }) async {
    await ref.read(mahasiswaApiProvider).update(
          id,
          Mahasiswa(
              id: id, nim: nim, nama: nama, prodi: prodi, angkatan: angkatan),
        );
    await refresh();
  }

  Future<void> remove(String id) async {
    await ref.read(mahasiswaApiProvider).delete(id);
    await refresh();
  }
}
