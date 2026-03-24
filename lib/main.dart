import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection_container.dart' as di;
import 'presentation/pages/auth/login_page.dart';
import 'presentation/bloc/auth/auth_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const EducaReciclaApp());
}

class EducaReciclaApp extends StatelessWidget {
  const EducaReciclaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.getIt<AuthBloc>()..add(const CheckAuthStatus()),
        ),
      ],
      child: MaterialApp(
        title: 'EducaRecicla',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) {
              // Navegar para MainPage será feito no listener do LoginPage
              return const LoginPage();
            }
            return const LoginPage();
          },
        ),
      ),
    );
  }
}
