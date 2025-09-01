import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../Cubit/ItemsCubit/items_cubit.dart';
import '../../Cubit/ItemsCubit/items_state.dart';
import '../../models/item_model.dart';
import '../Components/confirmation_dialog.dart';
import 'item_form_screen.dart';
import '../Components/theme_toggle_widget.dart';

class ItemsDashboardScreen extends StatelessWidget {
  const ItemsDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: const [ThemeToggleWidget()],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: BlocBuilder<ItemsCubit, ItemsState>(
            builder: (context, state) {
              if (state.isLoading && state.items.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.errorMessage != null) {
                return Center(child: Text(state.errorMessage!));
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  final bool isWide = constraints.maxWidth > 700;
                  final gridCount = isWide ? 3 : 1;
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridCount,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: isWide ? 1.5 : 1.2,
                    ),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) => _ItemCard(item: state.items[index]),
                  );
                },
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // final result = await Navigator.push<ItemModel?>(
          //   context,
          //   MaterialPageRoute(builder: (_) => const ItemFormScreen()),
          // );
          // if (result != null && context.mounted) {
          //   context.read<ItemsCubit>().addItem(result);
          // }
          await context.read<ItemsCubit>().getItems();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final ItemModel item;
  const _ItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final dateText = DateFormat.yMMMd().format(item.createdAt);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _buildImage(item)),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Text(dateText, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () async {
                        final updated = await Navigator.push<ItemModel?>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ItemFormScreen(existing: item),
                          ),
                        );
                        if (updated != null && context.mounted) {
                          context.read<ItemsCubit>().updateItem(updated);
                        }
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit'),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: () async {
                        final confirm = await showConfirmationDialog(
                          context: context,
                          title: 'Delete',
                          message: 'Are you sure you want to delete this item?',
                        );
                        if (confirm == true && context.mounted) {
                          context.read<ItemsCubit>().deleteItem(item.id);
                        }
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete'),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

Widget _buildImage(ItemModel item) {
  if (item.imageUrl.startsWith('file:')) {
    try {
      return Image.file(File(Uri.parse(item.imageUrl).toFilePath()), fit: BoxFit.cover);
    } catch (_) {
      return const Center(child: Icon(Icons.image_not_supported_outlined, size: 48));
    }
  }
  return CachedNetworkImage(
    imageUrl: item.imageUrl,
    fit: BoxFit.cover,
    errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported_outlined, size: 48),
  );
}


