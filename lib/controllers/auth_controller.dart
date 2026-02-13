import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;

  Rxn<User> user = Rxn<User>();
  RxString userRole = ''.obs;
  RxBool isLoading = false.obs;

  @override
  @override
  void onInit() {
    super.onInit();
    // Listen to Auth Changes (Login/Logout)
    _client.auth.onAuthStateChange.listen((AuthState state) {
      final Session? session = state.session;
      user.value = session?.user;

      if (session?.user != null) {
        _fetchUserRole(session!.user.id);
      } else {
        userRole.value = '';
      }
    });
  }

  Future<void> _fetchUserRole(String userId) async {
    try {
      final data = await _client
          .from('profiles')
          .select('role')
          .eq('id', userId)
          .single();
      userRole.value = data['role'];
    } catch (e) {
      print("Error fetching role: $e");
    }
  }

  Future<void> signUp(
    String email,
    String password,
    String name,
    String role,
  ) async {
    isLoading.value = true;
    try {
      await _client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': name, 'role': role},
      );
      Get.snackbar("Success", "Check your email for confirmation!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  // Add this inside your AuthController class

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      await _client.auth.signInWithPassword(email: email, password: password);
      // onAuthStateChange in onInit will handle the redirection
    } catch (e) {
      Get.snackbar(
        "Login Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
    userRole.value = ''; // Reset role on logout
  }
}
