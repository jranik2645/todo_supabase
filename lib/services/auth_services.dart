import 'dart:math';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthServices extends GetxService {
  SupabaseClient supabase = Supabase.instance.client;
  bool isLoading = false;

  User? currentUser;

  @override
  void onInit() {
    currentUser = supabase.auth.currentUser;
    supabase.auth.onAuthStateChange.listen((event){
            currentUser=event.session?.user;
    });
    super.onInit();
  }

  AuthServices(this.supabase);

  Future<bool> signIn(String email, String password) async {
    try {
      isLoading = true;
      await supabase.auth.signInWithPassword(email: email, password: password);
      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> signUp(String email, String password) async {
    try {
      isLoading = true;
      await supabase.auth.signInWithPassword(email: email, password: password);
      return true;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> signOut() async {
    try {
      await supabase.auth.signOut();
      return true;
    } catch (e) {
      rethrow;
    }
  }
}
