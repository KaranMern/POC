import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poc/Cubit/ItemsCubit/items_cubit.dart';
import 'package:poc/Cubit/ItemsCubit/items_state.dart';
import 'package:poc/models/item_model.dart';
import 'package:poc/services/api_service.dart';

class _MockApiService extends Mock implements ApiService {}

void main() {
  group('ItemsCubit', () {
    late _MockApiService api;
    late ItemsCubit cubit;

    setUp(() {
      api = _MockApiService();
      cubit = ItemsCubit(api);
    });

    tearDown(() async {
      await cubit.close();
    });

    test('initial state', () {
      expect(cubit.state.isLoading, false);
      expect(cubit.state.items, isEmpty);
      expect(cubit.state.errorMessage, isNull);
    });

    blocTest<ItemsCubit, ItemsState>(
      'emits loading then loaded list on getItems()',
      setUp: () {
        when(() => api.get(any())).thenAnswer((_) async => Response(
              data: {
                'products': [
                  {
                    'productId': '1',
                    'title': 'Item 1',
                    'description': 'Desc',
                    'image': 'https://picsum.photos/200',
                    'createdAt': DateTime.now().toIso8601String(),
                  }
                ]
              },
              requestOptions: RequestOptions(path: '/products'),
            ));
      },
      build: () => cubit,
      act: (c) => c.getItems(),
      expect: () => [
        isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
        isA<ItemsState>()
            .having((s) => s.isLoading, 'loading', false)
            .having((s) => s.items.length, 'items length', 1),
      ],
      verify: (_) {
        verify(() => api.get('/products')).called(1);
      },
    );

    blocTest<ItemsCubit, ItemsState>(
      'addItem inserts item at top',
      build: () => cubit,
      act: (c) async {
        await c.addItem(ItemModel(
          id: 'x',
          title: 't',
          description: 'd',
          imageUrl: 'u',
          createdAt: DateTime.now(),
        ));
      },
      expect: () => [
        isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
        isA<ItemsState>()
            .having((s) => s.isLoading, 'loading', false)
            .having((s) => s.items.length, 'items length', 1),
      ],
    );

    blocTest<ItemsCubit, ItemsState>(
      'updateItem replaces by id',
      build: () => cubit,
      seed: () => ItemsState(items: [
        ItemModel(
          id: '1',
          title: 'a',
          description: 'b',
          imageUrl: 'u',
          createdAt: DateTime.now(),
        ),
      ]),
      act: (c) async {
        await c.updateItem(ItemModel(
          id: '1',
          title: 'updated',
          description: 'b',
          imageUrl: 'u',
          createdAt: DateTime.now(),
        ));
      },
      expect: () => [
        isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
        isA<ItemsState>()
            .having((s) => s.isLoading, 'loading', false)
            .having((s) => s.items.first.title, 'updated title', 'updated'),
      ],
    );

    blocTest<ItemsCubit, ItemsState>(
      'deleteItem removes by id',
      build: () => cubit,
      seed: () => ItemsState(items: [
        ItemModel(
          id: '1',
          title: 'a',
          description: 'b',
          imageUrl: 'u',
          createdAt: DateTime.now(),
        ),
      ]),
      act: (c) async {
        await c.deleteItem('1');
      },
      expect: () => [
        isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
        isA<ItemsState>()
            .having((s) => s.isLoading, 'loading', false)
            .having((s) => s.items.isEmpty, 'empty', true),
      ],
    );
  });
}

// removed unused _FakeResponse helper


