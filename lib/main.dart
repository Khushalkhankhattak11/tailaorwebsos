import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/config/app_content.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/view_models/auth_view_model.dart';
import 'features/auth/views/auth_screen.dart';
import 'features/dashboard/data/dashboard_repository.dart';
import 'features/dashboard/view_models/dashboard_view_model.dart';
import 'features/dashboard/views/dashboard_screen.dart';
import 'firebase_options.dart';

import 'features/tracking/views/order_tracking_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TailorFlowApp());
}

class TailorFlowApp extends StatelessWidget {
  const TailorFlowApp({
    super.key,
    this.authRepository,
    this.dashboardRepository,
  });

  final AuthRepository? authRepository;
  final DashboardRepository? dashboardRepository;

  @override
  Widget build(BuildContext context) {
    final appContent = AppContentRepository().load();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(
            authRepository: authRepository ?? FirebaseAuthRepository(),
            appContent: appContent,
          ),
        ),
        ChangeNotifierProxyProvider<AuthViewModel, DashboardViewModel>(
          create: (_) => DashboardViewModel(
            appContent: appContent,
            dashboardRepository:
                dashboardRepository ??
                (Firebase.apps.isEmpty
                    ? LocalDashboardRepository()
                    : FirebaseDashboardRepository()),
          ),
          update: (_, authViewModel, dashboardViewModel) {
            final viewModel =
                dashboardViewModel ??
                DashboardViewModel(
                  appContent: appContent,
                  dashboardRepository:
                      dashboardRepository ??
                      (Firebase.apps.isEmpty
                          ? LocalDashboardRepository()
                          : FirebaseDashboardRepository()),
                );
            viewModel.updateAuthSession(authViewModel.session);
            return viewModel;
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TailorFlow',
        theme: AppTheme.light(),
        onGenerateRoute: (settings) {
          final uri = Uri.parse(settings.name ?? '');
          final orderParam = uri.queryParameters['order'];
          if (orderParam != null && orderParam.isNotEmpty) {
            return MaterialPageRoute(
              builder: (_) => OrderTrackingScreen(
                orderNo: orderParam,
                dashboardRepository: dashboardRepository,
              ),
            );
          }
          return null;
        },
        builder: (context, child) {
          // English mode only - LTR directionality
          return Directionality(
            textDirection: TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: Builder(
          builder: (context) {
            final uri = Uri.base;
            final orderParam = uri.queryParameters['order'];
            if (orderParam != null && orderParam.isNotEmpty) {
              return OrderTrackingScreen(
                orderNo: orderParam,
                dashboardRepository: dashboardRepository,
              );
            }
            return Consumer<AuthViewModel>(
              builder: (context, authViewModel, _) {
                if (authViewModel.isCheckingSession) {
                  return const _AuthSessionLoader();
                }
                return authViewModel.isAuthenticated
                    ? const DashboardScreen()
                    : const AuthScreen();
              },
            );
          },
        ),
      ),
    );
  }
}

class _AuthSessionLoader extends StatelessWidget {
  const _AuthSessionLoader();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
