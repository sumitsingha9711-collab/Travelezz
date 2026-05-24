// lib/app.dart
import 'package:flutter/material.dart';

// Import your screen widgets (make sure these files + class names exist)
import 'screens/splash_screen.dart';
import 'screens/index_screen.dart';
import 'screens/register_screen.dart';
import 'screens/qr_code_screen.dart';
import 'screens/geofencing_screen.dart';
import 'screens/panic_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/not_found_screen.dart';

/// Global keys so toasts can be shown from anywhere.
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

/// Lightweight QueryClient replacement (simple cache)
class QueryClient {
  final Map<String, dynamic> _cache = {};

  T? get<T>(String key) => _cache[key] as T?;
  void set<T>(String key, T value) => _cache[key] = value;
  bool contains(String key) => _cache.containsKey(key);
  void remove(String key) => _cache.remove(key);
}

/// Inherited widget to provide QueryClient down the tree
class QueryClientProvider extends InheritedWidget {
  final QueryClient client;
  const QueryClientProvider({
    required this.client,
    required super.child,
    super.key,
  });

  static QueryClient of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<QueryClientProvider>();
    return provider?.client ?? QueryClient();
  }

  @override
  bool updateShouldNotify(covariant QueryClientProvider oldWidget) =>
      oldWidget.client != client;
}

/// Simple Toaster/Notification helpers (replacements for Toaster & Sonner)
class Toaster {
  /// Show a default (info) snack
  static void show(String message,
      {Duration duration = const Duration(seconds: 3)}) {
    scaffoldMessengerKey.currentState?.clearSnackBars();
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show a success toast
  static void success(String message,
      {Duration duration = const Duration(seconds: 3)}) {
    scaffoldMessengerKey.currentState?.clearSnackBars();
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green[700],
      ),
    );
  }
}

/// Sonner-like destructive / prominent toast
class Sonner {
  static void showError(String message,
      {Duration duration = const Duration(seconds: 4)}) {
    scaffoldMessengerKey.currentState?.clearSnackBars();
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        duration: duration,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.red[700],
      ),
    );
  }
}

/// Simple loading spinner (used as Suspense fallback)
class LoadingSpinner extends StatelessWidget {
  const LoadingSpinner({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 48,
        height: 48,
        child: CircularProgressIndicator(strokeWidth: 3),
      ),
    );
  }
}

/// LazyLoad simulates React.Suspense lazy loading (here it just awaits a short delay
/// so the loading indicator is visible). If you actually need deferred imports,
/// you can replace the builder to do compute() or real Future work.
class LazyLoad extends StatelessWidget {
  final WidgetBuilder builder;
  final Duration delay;
  const LazyLoad(
      {required this.builder,
      this.delay = const Duration(milliseconds: 200),
      super.key});

  Future<Widget> _load(BuildContext context) async {
    await Future.delayed(delay);
    return Builder(builder: builder);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _load(context),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: LoadingSpinner());
        }
        if (snapshot.hasError) {
          return Scaffold(
              body: Center(child: Text('Load error: ${snapshot.error}')));
        }
        return snapshot.data!;
      },
    );
  }
}

/// The root App widget — corresponds to App.tsx
class MyApp extends StatelessWidget {
  final QueryClient queryClient;
  const MyApp({super.key, required this.queryClient});

  @override
  Widget build(BuildContext context) {
    return QueryClientProvider(
      client: queryClient,
      child: TooltipTheme(
        data: const TooltipThemeData(
          waitDuration: Duration(milliseconds: 400),
          showDuration: Duration(seconds: 3),
        ),
        child: MaterialApp(
          title: 'Travezz',
          debugShowCheckedModeBanner: false,
          navigatorKey: appNavigatorKey,
          scaffoldMessengerKey: scaffoldMessengerKey,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          ),

          // Routes: equivalent to React Router <Routes>
          // We use LazyLoad as the "Suspense fallback"
          routes: {
            '/': (ctx) => LazyLoad(builder: (_) => SplashScreen()),
            '/home': (ctx) => LazyLoad(builder: (_) => IndexScreen()),
            '/register': (ctx) => LazyLoad(builder: (_) => RegisterScreen()),
            '/qr-code': (ctx) => LazyLoad(builder: (_) => QRCodeScreen()),
            '/geofencing': (ctx) =>
                LazyLoad(builder: (_) => GeofencingScreen()),
            '/panic': (ctx) => LazyLoad(builder: (_) => PanicScreen()),
            '/dashboard': (ctx) => LazyLoad(builder: (_) => DashboardScreen()),
          },

          // Unknown route -> NotFound
          onUnknownRoute: (settings) => MaterialPageRoute(
            builder: (_) => LazyLoad(builder: (_) => NotFoundScreen()),
          ),
        ),
      ),
    );
  }
}
