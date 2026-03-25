import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'presentation/ui/movie_screen.dart';
import 'presentation/ui/movie_detail_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const MovieScreen(),
        ),
        GoRoute(
          path: '/movie/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return MovieDetailScreen(movieId: id);
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Star Wars Films',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}