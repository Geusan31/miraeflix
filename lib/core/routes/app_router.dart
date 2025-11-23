import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    routes: [
      // Splash
      GoRoute(
        path: RouteNames.splash,
        name: 'splash',
        builder: (context, state) => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),

      // Auth Routes
      GoRoute(
        path: RouteNames.login,
        name: 'login',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Login Page')),
        ),
      ),
      GoRoute(
        path: RouteNames.register,
        name: 'register',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Register Page')),
        ),
      ),

      // Main Navigation with Bottom Nav Bar
      GoRoute(
        path: RouteNames.home,
        name: 'home',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Home Page')),
        ),
      ),
      GoRoute(
        path: RouteNames.search,
        name: 'search',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Search Page')),
        ),
      ),
      GoRoute(
        path: RouteNames.library,
        name: 'library',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Library Page')),
        ),
      ),
      GoRoute(
        path: RouteNames.profile,
        name: 'profile',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Profile Page')),
        ),
      ),

      // Drama Detail
      GoRoute(
        path: RouteNames.dramaDetail,
        name: 'dramaDetail',
        builder: (context, state) {
          final id = state.pathParameters['id'];
          return Scaffold(
            body: Center(child: Text('Drama Detail: $id')),
          );
        },
      ),

      // Video Player
      GoRoute(
        path: RouteNames.videoPlayer,
        name: 'videoPlayer',
        builder: (context, state) {
          final dramaId = state.pathParameters['dramaId'];
          final episodeId = state.pathParameters['episodeId'];
          return Scaffold(
            body: Center(
              child: Text('Video Player: Drama $dramaId, Episode $episodeId'),
            ),
          );
        },
      ),

      // Drama by Country
      GoRoute(
        path: RouteNames.dramaByCountry,
        name: 'dramaByCountry',
        builder: (context, state) {
          final country = state.pathParameters['country'];
          return Scaffold(
            body: Center(child: Text('Dramas from: $country')),
          );
        },
      ),

      // Drama by Genre
      GoRoute(
        path: RouteNames.dramaByGenre,
        name: 'dramaByGenre',
        builder: (context, state) {
          final genre = state.pathParameters['genre'];
          return Scaffold(
            body: Center(child: Text('Dramas - Genre: $genre')),
          );
        },
      ),

      // Edit Profile
      GoRoute(
        path: RouteNames.editProfile,
        name: 'editProfile',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Edit Profile Page')),
        ),
      ),

      // Settings
      GoRoute(
        path: RouteNames.settings,
        name: 'settings',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Settings Page')),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              '404 - Page Not Found',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(RouteNames.home),
              child: const Text('Go to Home'),
            ),
          ],
        ),
      ),
    ),
  );
}