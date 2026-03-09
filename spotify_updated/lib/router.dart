import 'package:go_router/go_router.dart';
import 'auth/login_screen.dart';
import 'home/home_screen.dart';
import 'screens/album_detail_screen.dart';
import 'screens/category_playlists_screen.dart';
import 'screens/not_found_screen.dart';
import 'screens/playlist_detail_screen.dart';
import 'models/album_model.dart';
import 'models/category_model.dart';
import 'models/playlist_model.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/album/:id',
      builder: (context, state) {
        final album = state.extra as AlbumModel?;
        if (album != null) {
          return AlbumDetailScreen(album: album);
        } else {
          return const NotFoundScreen();
        }
      },
    ),
    GoRoute(
      path: '/category/:id',
      builder: (context, state) {
        final category = state.extra as CategoryModel?;
        if (category != null) {
          return CategoryPlaylistsScreen(category: category);
        } else {
          return const NotFoundScreen();
        }
      },
    ),
    GoRoute(
      path: '/playlist/:id',
      builder: (context, state) {
        final playlist = state.extra as PlaylistModel?;
        if (playlist != null) {
          return PlaylistDetailScreen(playlist: playlist);
        } else {
          return const NotFoundScreen();
        }
      },
    ),
  ],
  errorBuilder: (context, state) => const NotFoundScreen(),
);