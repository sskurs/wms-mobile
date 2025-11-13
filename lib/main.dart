import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wms_mobile/config/router_config.dart';
import 'package:wms_mobile/config/theme_config.dart';
import 'package:wms_mobile/providers/auth_provider.dart';
import 'package:wms_mobile/providers/dashboard_provider.dart';
import 'package:wms_mobile/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage service
  await StorageService().initialize();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider()..initialize(),
        ),
        ChangeNotifierProvider(
          create: (_) => DashboardProvider(),
        ),
      ],
      child: MaterialApp.router(
        title: 'WMS Mobile',
        theme: ThemeConfig.getLightTheme(),
        darkTheme: ThemeConfig.getDarkTheme(),
        themeMode: ThemeMode.light,
        routerConfig: goRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
