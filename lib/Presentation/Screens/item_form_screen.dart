import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../models/item_model.dart';
import '../Components/primary_button_widget.dart';

class ItemFormScreen extends StatefulWidget {
  final ItemModel? existing;
  const ItemFormScreen({super.key, this.existing});

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  DateTime _createdAt = DateTime.now();
  XFile? _image;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing != null) {
      _titleController.text = existing.title;
      _descController.text = existing.description;
      _createdAt = existing.createdAt;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final result = await picker.pickImage(source: ImageSource.gallery);
    if (result != null) {
      setState(() => _image = result);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final id = widget.existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString();
    final imageUrl = widget.existing?.imageUrl ?? 'https://picsum.photos/seed/$id/600/400';
    final item = ItemModel(
      id: id,
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      imageUrl: _image != null ? File(_image!.path).uri.toString() : imageUrl,
      createdAt: _createdAt,
    );
    Navigator.pop(context, item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.existing == null ? 'Add Item' : 'Edit Item')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(labelText: 'Title'),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Enter title' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descController,
                      decoration: const InputDecoration(labelText: 'Description'),
                      maxLines: 3,
                      validator: (v) => v == null || v.trim().isEmpty ? 'Enter description' : null,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text('Created: ${DateFormat.yMMMd().format(_createdAt)}'),
                        ),
                        TextButton(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                              initialDate: _createdAt,
                            );
                            if (picked != null) setState(() => _createdAt = picked);
                          },
                          child: const Text('Pick Date'),
                        )
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _pickImage,
                            icon: const Icon(Icons.photo_library_outlined),
                            label: const Text('Pick Image'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_image != null)
                      Text('Selected: ${_image!.name}', maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 20),
                    PrimaryButtonWidget(
                      label: widget.existing == null ? 'Add' : 'Update',
                      onPressed: _submit,
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


