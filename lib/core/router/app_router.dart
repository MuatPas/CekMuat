import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/delivery_note/presentation/delivery_note_screen.dart';
import '../../features/delivery_note/presentation/qr_scanner_screen.dart';
import '../../features/history/presentation/history_screen.dart';
import '../../features/history/presentation/trip_detail_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/load_check/presentation/load_input_screen.dart';
import '../../features/load_check/presentation/load_result_screen.dart';
import '../../features/load_check/presentation/trip_split_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/trucks/presentation/truck_form_screen.dart';
import '../../features/trucks/presentation/truck_list_screen.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = createAppRouter();
  ref.onDispose(router.dispose);
  return router;
});

GoRouter createAppRouter({String initialLocation = AppRoutes.home}) {
  return GoRouter(
    initialLocation: initialLocation,
    // TODO(Minggu 2): redirect ke S01 bila belum masuk (FR-01),
    // kecuali untuk verifikasi surat jalan.
    routes: [
      // Layar di luar navigasi bawah.
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.scan,
        builder: (context, state) => const QrScannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.check,
        builder: (context, state) => const LoadInputScreen(),
      ),
      GoRoute(
        path: AppRoutes.checkResult,
        builder: (context, state) => const LoadResultScreen(),
      ),
      GoRoute(
        path: AppRoutes.checkSplit,
        builder: (context, state) => const TripSplitScreen(),
      ),
      GoRoute(
        path: '/notes/:tripId',
        builder: (context, state) => DeliveryNoteScreen(
          tripId: state.pathParameters['tripId']!,
        ),
      ),

      // Navigasi bawah: Beranda · Truk · Riwayat · Profil.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.trucks,
                builder: (context, state) => const TruckListScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (context, state) => const TruckFormScreen(),
                  ),
                  GoRoute(
                    path: ':truckId/edit',
                    builder: (context, state) => TruckFormScreen(
                      truckId: state.pathParameters['truckId'],
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                builder: (context, state) => const HistoryScreen(),
                routes: [
                  GoRoute(
                    path: ':tripId',
                    builder: (context, state) => TripDetailScreen(
                      tripId: state.pathParameters['tripId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Halaman tidak ditemukan')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Alamat tidak dikenal: ${state.uri}'),
        ),
      ),
    ),
  );
}
