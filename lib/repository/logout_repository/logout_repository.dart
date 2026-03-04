import 'package:supabase_flutter/supabase_flutter.dart';

class LogoutRepository {
  final supabase = Supabase.instance.client;

  Future<void> logOut() async {
    await supabase.auth.signOut();
  }
}