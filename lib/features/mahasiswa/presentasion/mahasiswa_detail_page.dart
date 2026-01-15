import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/mahasiswa_controller.dart';

final mahasiswaDetailProvider = FutureProvider.family((ref, String id) {
  return ref.watch(mahasiswaApiProvider).fetchById(id);
});

class MahasiswaDetailPage extends ConsumerWidget {
  final String id;
  const MahasiswaDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(mahasiswaDetailProvider(id));

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mahasiswa')),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (m) => Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.nama, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text('NIM: ${m.nim}'),
                  Text('Prodi: ${m.prodi}'),
                  Text('Angkatan: ${m.angkatan}'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
