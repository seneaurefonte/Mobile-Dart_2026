import 'package:flutter/material.dart';
import '../screens/add_appointment_screen.dart';
import '../screens/home_screen.dart';

/// Centralized route names for the application.
class AppRoutes {
  static const String home = '/';
  static const String addAppointment = '/add-appointment';
}

/// Generates routes based on [settings.name].
Route<dynamic>? generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.home:
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    case AppRoutes.addAppointment:
      return MaterialPageRoute(builder: (_) => const AddAppointmentScreen());
    default:
      // Unknown route – show a simple error page.
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Page Not Found')),
          body: Center(
            child: Text('No route defined for ${settings.name}'),
          ),
        ),
      );
  }
}
