import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import 'login_screen.dart';
// Import your dummy Dashboard/Home screens for now
import '../owner/owner_dashboard.dart';
import '../player/player_home.dart';

class AuthWrapper extends GetView<AuthController> {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // 1. If no user is logged in, show Login
      if (controller.user.value == null) {
        return LoginScreen();
      }

      // 2. If user is logged in but role isn't fetched yet, show Loader
      if (controller.userRole.value.isEmpty) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator(color: Colors.green)),
        );
      }

      // 3. Route based on role
      if (controller.userRole.value == 'owner') {
        print("Routing to Owner Dashboard");
        return const OwnerDashboard();
      } else {
        return const PlayerHome();
      }
    });
  }
}
