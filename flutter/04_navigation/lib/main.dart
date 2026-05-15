import 'package:flutter/material.dart';
import 'screens/list_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/create_screen.dart';

void main() {
  runApp(const NavigationApp());
}

class NavigationApp extends StatelessWidget {
  const NavigationApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chapitre 4 - Navigation',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const ListScreen());
          case '/create':
            return MaterialPageRoute(builder: (_) => const CreateScreen());
          case '/detail':
            // Extraction des arguments passés à la route
            final args = settings.arguments as String?;
            return MaterialPageRoute(
              builder: (_) => DetailScreen(itemData: args ?? 'No data'),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: const Text('Error')),
                body: const Center(child: Text('Page not found')),
              ),
            );
        }
      },
    );
  }
}
