import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Cubit/AuthCubit/auth_cubit.dart';
import '../../Cubit/AuthCubit/auth_state.dart';
import '../Components/primary_button_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Welcome', style: Theme.of(context).textTheme.headlineLarge),
                      const SizedBox(height: 16),
                      Text('Sign in to continue', style: Theme.of(context).textTheme.bodyLarge),
                      const SizedBox(height: 32),
                      Icon(Icons.login, size: 64, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 16),
                      PrimaryButtonWidget(
                        label: 'Sign in with Google',
                        isLoading: state.isLoading,
                        onPressed: () => context.read<AuthCubit>().signInWithGoogle(),
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        Text(state.errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                      ]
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


