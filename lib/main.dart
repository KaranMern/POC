import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_alice/alice.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:overlay_support/overlay_support.dart';
import 'Network/alice_Configuration.dart';
import 'firebase_options.dart';
import 'themes/light_theme.dart';
import 'themes/dark_theme.dart';
import 'Presentation/Screens/login_screen.dart';
import 'Presentation/Screens/home_screen.dart';
import 'Cubit/AuthCubit/auth_cubit.dart';
import 'Cubit/AuthCubit/auth_state.dart';
import 'Cubit/ItemsCubit/items_cubit.dart';
import 'Cubit/ThemeCubit/theme_cubit.dart';
import 'Cubit/ThemeCubit/theme_state.dart';
import 'services/api_service.dart';
import 'Flavor/flavor_config.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final alice = Alice(showNotification: true,showInspectorOnShake: true);
  dioProvider.initAlice(alice);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(OverlaySupport.global(child: MyApp(),));
}

class MyApp extends StatelessWidget{
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()..initialAuth()),
        BlocProvider(create: (_) => ItemsCubit(ApiService())),
        BlocProvider(create: (_) => ThemeCubit()..initTheme()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: FlavorConfig.appFlavor.toString(),
            theme: buildLightTheme(),
            darkTheme: buildDarkTheme(),
            navigatorKey: dioProvider.navigatorKey,
            themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            debugShowCheckedModeBanner: false,
            home: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                if (state.isLoggedIn) return HomeScreen();
                return const LoginScreen();
              },
            ),
          );
        },
      ),
    );
  }
}

