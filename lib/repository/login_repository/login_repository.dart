import 'package:supabase_flutter/supabase_flutter.dart';

class LoginRepository {
  final supabase = Supabase.instance.client;
  Future<dynamic> loginWithPassword(Map<String, dynamic> data) async {
    final AuthResponse res = await supabase.auth.signInWithPassword(
      email: data['email'],
      password: data['password'],
    );

    return res;
  }
}
