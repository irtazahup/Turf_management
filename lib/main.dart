import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
import 'package:turn_management/controllers/auth_controller.dart';
import 'package:turn_management/controllers/turf_controller.dart';
import 'package:turn_management/view/auth/auth_wrapper.dart';

void main() async {
  // Ensure Flutter engine is ready before any async calls
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Load Environment Variables (Never hardcode credentials)
  await dotenv.load(fileName: ".env");

  // 2. Initialize Supabase Backend
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  // 3. Inject Global Controllers
  // Using permanent: true ensures the Auth state stays alive throughout the app lifecycle
  Get.put(AuthController(), permanent: true);
  Get.put(TurfController(), permanent: true);

  runApp(const TurfFlowApp());
}

class TurfFlowApp extends StatelessWidget {
  const TurfFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    // We use GetMaterialApp for reactive routing and snackbar management
    return GetMaterialApp(
      title: 'TurfFlow SaaS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green, // Appropriate for a sports/turf app
          primary: Colors.green.shade700,
        ),
        // Senior Dev Tip: Define global input decoration for a consistent SaaS look
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
      ),
      // The Gatekeeper: AuthWrapper decides if the user sees Login, Owner, or Player UI
      home: const AuthWrapper(),
    );
  }
}
