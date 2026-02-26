import 'package:go_router/go_router.dart';
import 'screens/list_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/form_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ListScreen(),
    ),
    GoRoute(
      path: '/detail/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return DetailScreen(postId: id);
      },
    ),
    GoRoute(
      path: '/formulaire',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return FormScreen(postExistant: extra?['post']);
      },
    ),
  ],
);
