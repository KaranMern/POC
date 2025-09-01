import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc/Cubit/ThemeCubit/theme_cubit.dart';
import 'package:poc/Cubit/ThemeCubit/theme_state.dart';
import 'package:poc/Cubit/ItemsCubit/items_cubit.dart';
import 'package:poc/Cubit/ItemsCubit/items_state.dart';
import 'package:poc/services/api_service.dart';
import 'package:poc/Presentation/Screens/items_dashboard_screen.dart';
import 'package:poc/models/item_model.dart';
import 'package:dio/dio.dart';

class _FakeItemsCubit extends ItemsCubit {
  _FakeItemsCubit() : super(_FakeApiService());
}

class _FakeApiService implements ApiService {
  @override
  Future<Response<dynamic>> delete(String path) =>
      Future.error(UnimplementedError());

  @override
  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? query}) =>
      Future.error(UnimplementedError());

  @override
  Future<Response<dynamic>> post(String path, {Map<String, dynamic>? data}) =>
      Future.error(UnimplementedError());

  @override
  Future<Response<dynamic>> put(String path, {Map<String, dynamic>? data}) =>
      Future.error(UnimplementedError());
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
  });

  testGoldens('ItemsDashboardScreen - light and dark', (tester) async {
    final items = [
      ItemModel(
        id: '1',
        title: 'Item 1',
        description: 'Description of item 1',
        imageUrl: 'https://picsum.photos/seed/1/600/400',
        createdAt: DateTime(2024, 1, 1),
      ),
      ItemModel(
        id: '2',
        title: 'Item 2',
        description: 'Description of item 2',
        imageUrl: 'https://picsum.photos/seed/2/600/400',
        createdAt: DateTime(2024, 1, 2),
      ),
    ];

    final cubit = _FakeItemsCubit();
    cubit.emit(ItemsState(items: items));

    final widget = MultiBlocProvider(
      providers: [
        BlocProvider<ItemsCubit>.value(value: cubit),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: MaterialApp(
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        home: const ItemsDashboardScreen(),
      ),
    );

    await mockNetworkImagesFor(() async {
      await tester.pumpWidgetBuilder(
        widget,
        surfaceSize: const Size(800, 600),
      );
      await screenMatchesGolden(tester, 'items_dashboard_light');
    });

    // Dark theme capture
    await mockNetworkImagesFor(() async {
      await tester.pumpWidgetBuilder(
        MultiBlocProvider(
          providers: [
            BlocProvider<ItemsCubit>.value(value: cubit),
            BlocProvider(create: (_) => ThemeCubit()),
          ],
          child: MaterialApp(
            themeMode: ThemeMode.dark,
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            home: const ItemsDashboardScreen(),
          ),
        ),
        surfaceSize: const Size(800, 600),
      );
      await screenMatchesGolden(tester, 'items_dashboard_dark');
    });
  });
}


