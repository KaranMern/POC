import 'package:bloc/bloc.dart';
import '../../CommonFunctions/firebase_error_log.dart';
import '../../models/item_model.dart';
import '../../services/api_service.dart';
import 'items_state.dart';

class ItemsCubit extends Cubit<ItemsState> {
  ItemsCubit(this._apiService) : super(const ItemsState());

  final ApiService _apiService;

  Future<void> getItems() async {
    emit(ItemsState(isLoading: true, errorMessage: null));
    try {
      final response = await _apiService.get('https://dummyjson.com/products');
      final list = (response.data['products'] as List<dynamic>)
          .map((e) => ItemModel.fromMap(e as Map<String, dynamic>))
          .toList();
      emit(ItemsState(isLoading: false, items: list));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'getItems');
      emit(ItemsState(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> addItem(ItemModel item) async {
    final List<ItemModel> previousItems = List<ItemModel>.from(state.items);
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final List<ItemModel> updated = List<ItemModel>.from(previousItems)..insert(0, item);
      emit(ItemsState(isLoading: false, items: updated));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'addItem');
      emit(ItemsState(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> updateItem(ItemModel item) async {
    final List<ItemModel> previousItems = List<ItemModel>.from(state.items);
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final List<ItemModel> updated = previousItems.map((i) => i.id == item.id ? item : i).toList();
      emit(ItemsState(isLoading: false, items: updated));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'updateItem');
      emit(ItemsState(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> deleteItem(String id) async {
    final List<ItemModel> previousItems = List<ItemModel>.from(state.items);
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final List<ItemModel> updated = previousItems.where((i) => i.id != id).toList();
      emit(ItemsState(isLoading: false, items: updated));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'deleteItem');
      emit(ItemsState(isLoading: false, errorMessage: e.toString()));
    }
  }
}


