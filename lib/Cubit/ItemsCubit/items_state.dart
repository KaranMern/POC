import '../../models/item_model.dart';

class ItemsState {
  final bool isLoading;
  final List<ItemModel> items;
  final String? errorMessage;

  const ItemsState({
    this.isLoading = false,
    this.items = const [],
    this.errorMessage,
  });

  ItemsState copyWith({
    bool? isLoading,
    List<ItemModel>? items,
    String? errorMessage,
  }) {
    return ItemsState(
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }
}


