import 'package:go_router/go_router.dart';
import 'package:meal_anim/core/routing/app_routes.dart';
import 'package:meal_anim/views/home_view.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homeScreen,
    routes: [
      GoRoute(
        name: AppRoutes.homeScreen,
        path: AppRoutes.homeScreen,
        builder: (context, state) => const HomeView(),
      ),
    ],
  );
}
