import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mahasiswa_model.dart';
import '../state/mahasiswa_controller.dart';

class MahasiswaFormPage extends ConsumerStatefulWidget {
  final Mahasiswa? editData;
  const MahasiswaFormPage({super.key, this.editData});

  @override
  ConsumerState<MahasiswaFormPage> createState() => _MahasiswaFormPageState();
}

class _MahasiswaFormPageState extends ConsumerState<MahasiswaFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nim;
  late final TextEditingController _nama;
  late final TextEditingController _prodi;
  late final TextEditingController _angkatan;

  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final e = widget.editData;
    _nim = TextEditingController(text: e?.nim ?? '');
    _nama = TextEditingController(text: e?.nama ?? '');
    _prodi = TextEditingController(text: e?.prodi ?? '');
    _angkatan = TextEditingController(text: e?.angkatan.toString() ?? '');
  }

  @override
  void dispose() {
    _nim.dispose();
    _nama.dispose();
    _prodi.dispose();
    _angkatan.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);
    try {
      final angkatan = int.parse(_angkatan.text.trim());

      if (widget.editData == null) {
        await ref.read(mahasiswaListProvider.notifier).add(
              nim: _nim.text.trim(),
              nama: _nama.text.trim(),
              prodi: _prodi.text.trim(),
              angkatan: angkatan,
            );
      } else {
        await ref.read(mahasiswaListProvider.notifier).edit(
              id: widget.editData!.id,
              nim: _nim.text.trim(),
              nama: _nama.text.trim(),
              prodi: _prodi.text.trim(),
              angkatan: angkatan,
            );
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(widget.editData == null
                  ? 'Berhasil ditambah'
                  : 'Berhasil diupdate')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Gagal: $e')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editData != null;

    return Scaffold(
      appBar:
          AppBar(title: Text(isEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nim,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'NIM wajib' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nama,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nama wajib' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prodi,
                decoration: const InputDecoration(labelText: 'Prodi'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Prodi wajib' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _angkatan,
                decoration: const InputDecoration(labelText: 'Angkatan'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Angkatan wajib';
                  final n = int.tryParse(v.trim());
                  if (n == null) return 'Angkatan harus angka';
                  if (n < 2000 || n > 2100) return 'Angkatan tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(isEdit ? 'Simpan' : 'Tambah'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
