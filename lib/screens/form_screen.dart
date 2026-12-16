import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import '../providers/book_provider.dart';

class FormScreen extends StatefulWidget {
  final Book? book;

  const FormScreen({super.key, this.book});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _authorController;
  late TextEditingController _borrowerController;
  late TextEditingController _notesController;

  String _selectedCategory = 'Teknologi & Komputer';
  String _selectedStatus = 'Ingin Dibaca';
  bool _isBorrowed = false;

  final List<String> _categories = [
    'Teknologi & Komputer',
    'Fiksi & Novel',
    'Pengembangan Diri',
    'Agama & Filsafat',
    'Bisnis & Ekonomi',
    'Lainnya',
  ];

  final List<String> _statuses = ['Ingin Dibaca', 'Sedang Dibaca', 'Selesai'];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.book?.title ?? '');
    _authorController = TextEditingController(text: widget.book?.author ?? '');
    _borrowerController =
        TextEditingController(text: widget.book?.borrowerName ?? '');
    _notesController = TextEditingController(text: widget.book?.notes ?? '');

    if (widget.book != null) {
      _selectedCategory = widget.book!.category;
      _selectedStatus = widget.book!.status;
      _isBorrowed = widget.book!.isBorrowed;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _borrowerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    final bookData = Book(
      id: widget.book?.id,
      title: _titleController.text.trim(),
      author: _authorController.text.trim(),
      category: _selectedCategory,
      status: _selectedStatus,
      isBorrowed: _isBorrowed,
      borrowerName: _isBorrowed ? _borrowerController.text.trim() : null,
      notes: _notesController.text.trim(),
    );

    final provider = context.read<BookProvider>();
    if (widget.book == null) {
      await provider.addBook(bookData);
    } else {
      await provider.updateBook(bookData);
    }

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.book == null
                ? 'Buku berhasil ditambahkan'
                : 'Perubahan disimpan',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.book != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Ubah Data Buku' : 'Tambah Buku Baru'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Buku *',
                border: OutlineInputBorder(),
              ),
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? 'Judul buku wajib diisi'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _authorController,
              decoration: const InputDecoration(
                labelText: 'Nama Penulis *',
                border: OutlineInputBorder(),
              ),
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? 'Nama penulis wajib diisi'
                  : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: _categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedCategory = val);
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedStatus,
              decoration: const InputDecoration(
                labelText: 'Status Bacaan',
                border: OutlineInputBorder(),
              ),
              items: _statuses
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedStatus = val);
              },
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Buku Sedang Dipinjam Teman?'),
              subtitle: const Text('Aktifkan untuk mencatat nama peminjam'),
              value: _isBorrowed,
              onChanged: (val) => setState(() => _isBorrowed = val),
              contentPadding: EdgeInsets.zero,
            ),
            if (_isBorrowed) ...[
              const SizedBox(height: 8),
              TextFormField(
                controller: _borrowerController,
                decoration: const InputDecoration(
                  labelText: 'Nama Peminjam *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (val) {
                  if (_isBorrowed && (val == null || val.trim().isEmpty)) {
                    return 'Nama peminjam wajib diisi jika buku dipinjam';
                  }
                  return null;
                },
              ),
            ],
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Catatan / Kutipan Penting (Opsional)',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saveForm,
              icon: const Icon(Icons.save),
              label: Text(isEdit ? 'Simpan Perubahan' : 'Simpan Buku'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
