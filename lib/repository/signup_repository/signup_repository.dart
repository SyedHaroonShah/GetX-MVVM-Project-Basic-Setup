import 'package:supabase_flutter/supabase_flutter.dart';

class SignupRepository {
  final supabase = Supabase.instance.client;
  Future<AuthResponse> signUpWithEmail(Map<String, dynamic> data) async {
    final res = await supabase.auth.signUp(
      email: data['email'],
      password: data['password'],
      data: {
        'full_name': data['fullname'], // metadata
      },
    );

    return res;
  }
}
