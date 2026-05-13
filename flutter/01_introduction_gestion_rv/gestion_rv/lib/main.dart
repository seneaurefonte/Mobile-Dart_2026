import 'package:flutter/material.dart';

// ========================================
// POINT D'ENTRÉE DE L'APPLICATION
// ========================================
// main() : fonction principale qui lance l'app
// - C'est le premier code exécuté quand on lance l'app
// - Elle appelle runApp() qui enregistre le widget principal
void main() {
  runApp(const GestionRVApp());
}

// ========================================
// WIDGET RACINE (ROOT WIDGET)
// ========================================
// GestionRVApp : widget sans état (stateless)
// - Définit la configuration GLOBALE de l'app
// - Ici on configure :
//   * Le thème (couleurs, typo, etc.)
//   * Les routes de navigation
//   * La page d'accueil
class GestionRVApp extends StatelessWidget {
  const GestionRVApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Titre de l'app (visible dans les tasks switcher, etc.)
      title: 'Gestion Demande de RV',
      
      // Configuration du thème
      theme: ThemeData(
        // Couleur primaire = la couleur de l'AppBar et des boutons
        primarySwatch: Colors.blue,
        
        // On peut personnaliser d'autres éléments du thème ici
        useMaterial3: true, // Active le design Material 3 (plus moderne)
      ),
      
      // home : le widget affichée au démarrage
      home: const HomeScreen(),
    );
  }
}

// ========================================
// ÉCRAN PRINCIPAL (HOME SCREEN)
// ========================================
// HomeScreen : widget sans état
// - Premier écran visible avec AppBar + texte de bienvenue
// - Dans les chapitres suivants, on y ajoutera la liste des RV
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold = squelette de base d'une page (AppBar, body, FAB, etc.)
      
      // ========================================
      // APP BAR (barre en haut)
      // ========================================
      appBar: AppBar(
        // Titre affiché dans l'AppBar
        title: const Text('Gestion Demande de RV'),
        
        // Couleur du titre (blanc par défaut sur AppBar)
        centerTitle: true,
        
        // Élevation = ombre sous l'AppBar (donne du relief)
        elevation: 2,
      ),
      
      // ========================================
      // BODY (corps de la page)
      // ========================================
      body: const Center(
        // Center : centrer le contenu
        child: Column(
          // Column : empile les widgets verticalement
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Texte principal
            Text(
              '👋 Bienvenue !',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 20), // Espacement vertical
            
            // Sous-titre explicatif
            Text(
              'Gestion des demandes de rendez-vous',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 40),
            
            // Message d'état
            Text(
              '📝 Les chapitres suivants ajouteront :',
              style: TextStyle(fontSize: 16),
            ),
            
            SizedBox(height: 16),
            
            // Liste des fonctionnalités à venir
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: const [
                  BulletPoint(text: 'Création de nouvelles demandes'),
                  BulletPoint(text: 'Affichage de la liste'),
                  BulletPoint(text: 'Navigation entre les écrans'),
                  BulletPoint(text: 'Sauvegarde des données'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ========================================
// WIDGET RÉUTILISABLE : Point de liste
// ========================================
// BulletPoint : petit widget pour afficher un point de liste
// - Montre comment créer un widget personnalisé
// - Réutilisable partout dans l'app
class BulletPoint extends StatelessWidget {
  final String text;
  
  const BulletPoint({
    Key? key,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // Puce
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 20,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          // Texte
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
