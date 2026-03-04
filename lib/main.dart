import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:getxmvvm/resources/localizations/languages.dart';
import 'package:getxmvvm/resources/routes/app_routes.dart';
import 'package:getxmvvm/utils/utils.dart';
import 'package:getxmvvm/view/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'data/env/env.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: "https://tqiahanxjfuoyvxvyzqt.supabase.co",
    anonKey: "sb_publishable_afLlrxeTHYJYHSC8plQErw_OIGBK3y8",
    authOptions: const FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
    ),
    realtimeClientOptions: const RealtimeClientOptions(
      logLevel: RealtimeLogLevel.info,
    ),
    storageOptions: const StorageClientOptions(retryAttempts: 10),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: Utils.getFontFamily(),
        primarySwatch: Colors.blue,
      ),
      translations: Languages(),
      locale: const Locale("en", "US"),
      fallbackLocale: const Locale("en", "US"),
      home: const SplashScreen(),
      getPages: AppRoutes.appRoutes(),
    );
  }
}

// Haroon210976@$&
