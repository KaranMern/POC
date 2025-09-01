import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Cubit/AuthCubit/auth_cubit.dart';
import '../../Cubit/AuthCubit/auth_state.dart';
import '../Components/theme_toggle_widget.dart';
import '../../Flavor/flavor_config.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: const [ThemeToggleWidget()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(FlavorConfig.appFlavor.toString(), style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      _AppVersionText(),
                      const SizedBox(height: 24),
                      if (state.isLoggedIn && state.photoUrl != null)
                        CircleAvatar(radius: 40, backgroundImage: NetworkImage(state.photoUrl!)),
                      const SizedBox(height: 12),
                      if (state.isLoggedIn)
                        Text(state.userName ?? '', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      if (state.isLoggedIn)
                        Text(state.userEmail ?? ''),
                      const SizedBox(height: 24),
                      if (state.isLoggedIn)
                        FilledButton.icon(
                          onPressed: () => context.read<AuthCubit>().signOut(),
                          icon: const Icon(Icons.logout),
                          label: const Text('Logout'),
                        )
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppVersionText extends StatefulWidget {
  @override
  State<_AppVersionText> createState() => _AppVersionTextState();
}

class _AppVersionTextState extends State<_AppVersionText> {
  String? _version;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() {
        _version = '${info.appName} v${info.version}+${info.buildNumber}';
      });
    } catch (_) {
      // silently ignore
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(_version ?? '');
  }
}


