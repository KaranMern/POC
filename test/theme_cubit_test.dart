import 'package:flutter_test/flutter_test.dart';
import 'package:poc/Cubit/ThemeCubit/theme_cubit.dart';

void main() {
  group('ThemeCubit', () {
    test('initial state is light mode', () {
      final cubit = ThemeCubit();
      expect(cubit.state.isDarkMode, false);
    });

    test('toggleTheme flips the mode', () {
      final cubit = ThemeCubit();
      final before = cubit.state.isDarkMode;
      cubit.toggleTheme();
      expect(cubit.state.isDarkMode, !before);
    });
  });
}


