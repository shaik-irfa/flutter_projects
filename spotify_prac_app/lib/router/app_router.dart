import 'package:go_router/go_router.dart';
import 'package:spotify_prac_app/auth/login_screen.dart';
import 'package:spotify_prac_app/home/home_screen.dart';
import 'package:spotify_prac_app/screens/featured_playlists_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/featured-playlists',
      builder: (context, state) => const FeaturedPlaylistsScreen(),
    ),
  ],
);
