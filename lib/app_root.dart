import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_state.dart';
import 'features/auth/presentation/bloc/auth_event.dart';

import 'features/auth/presentation/pages/role_selection_page.dart';
import 'features/auth/presentation/pages/auth_credentials_page.dart';
import 'features/notes/presentation/pages/dashboard_page.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(CheckAuthStatus());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading || state is AuthInitial) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is AuthUnauthenticated) {
          return const RoleSelectionPage();
        }

        if (state is AuthRoleSelected) {
          return AuthCredentialsPage(role: state.role);
        }

        if (state is AuthAuthenticated) {
          return DashboardPage(role: state.role, username: state.username);
        }

        return const SizedBox();
      },
    );
  }
}
