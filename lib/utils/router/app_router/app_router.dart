import 'package:go_router/go_router.dart';

import '../../global_variable.dart';
import '../../navigator_key_class.dart';
import '../navigation_routes/navigation_routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: GlobalVariables.globalNavigatorKey,
    routes: AppRoutes.routes,
  );
}
