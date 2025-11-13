import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wms_mobile/screens/home_screen.dart';
import 'package:wms_mobile/screens/login_screen.dart';
import 'package:wms_mobile/screens/inventory_screen.dart';
import 'package:wms_mobile/screens/settings_screen.dart';

/// App router configuration
final goRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/inventory',
      name: 'inventory',
      builder: (context, state) => const InventoryScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Error')),
    body: Center(
      child: Text('Route not found: ${state.uri}'),
    ),
  ),
);
