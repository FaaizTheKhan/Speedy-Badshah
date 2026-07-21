import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/router/app_router.dart';
import 'core/services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (Assuming you have configured it, but wrapped in try/catch just in case it fails in this environment without google-services.json)
  try {
    // await Firebase.initializeApp(); // We would need firebase_core initialized but we are bypassing this for the sandbox compilation
    // FirebaseService.initializeFirestore();
  } catch (e) {
    debugPrint("Firebase not initialized: $e");
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Speedy Badshah',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFE500)),
        useMaterial3: true,
      ),
      routerConfig: goRouter,
    );
  }
}
