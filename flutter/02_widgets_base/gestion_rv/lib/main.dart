import 'package:flutter/material.dart';

// ========================================
// POINT D'ENTRÉE
// ========================================
void main() {
  runApp(const GestionRVApp());
}

// ========================================
// WIDGET RACINE
// ========================================
class GestionRVApp extends StatelessWidget {
  const GestionRVApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion Demande de RV',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ========================================
// ÉCRAN PRINCIPAL (Maintenant avec État)
// ========================================
// HomeScreen est maintenant StatefulWidget
// car on va gérer une liste de demandes
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ========================================
  // DONNÉES
  // ========================================
  // Liste pour stocker les demandes de RV
  final List<DemandeRV> demandes = [];

  // Contrôleurs pour les champs de saisie
  final TextEditingController nomController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController heureController = TextEditingController();

  // ========================================
  // MÉTHODE POUR AJOUTER UNE DEMANDE
  // ========================================
  void ajouterDemande() {
    // Vérification basique : les champs ne doivent pas être vides
    if (nomController.text.isEmpty ||
        dateController.text.isEmpty ||
        heureController.text.isEmpty) {
      // Afficher un message d'erreur
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez remplir tous les champs !'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Créer une nouvelle demande
    final nouvelleDemande = DemandeRV(
      nom: nomController.text,
      date: dateController.text,
      heure: heureController.text,
    );

    // Ajouter à la liste
    setState(() {
      demandes.add(nouvelleDemande);
    });

    // Nettoyer les champs
    nomController.clear();
    dateController.clear();
    heureController.clear();

    // Afficher un message de succès
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demande ajoutée avec succès !'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    // Nettoyer les contrôleurs quand le widget est détruit
    nomController.dispose();
    dateController.dispose();
    heureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion Demande de RV'),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        // SingleChildScrollView : permet de scroller si contenu > écran
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========================================
            // SECTION 1 : FORMULAIRE
            // ========================================
            Text(
              'Nouvelle Demande',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),

            // Conteneur pour le formulaire
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                // Couleur de fond légère
                color: Colors.blue.shade50,
                // Bordure arrondie
                borderRadius: BorderRadius.circular(12),
                // Ombre légère
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // ========================================
                  // WIDGET 1 : TEXTFIELD - Champ de texte
                  // ========================================
                  TextField(
                    controller: nomController,
                    // Décoration du champ
                    decoration: InputDecoration(
                      // Label : texte gris au-dessus du champ
                      labelText: 'Nom du client',
                      // Icône à gauche
                      prefixIcon: const Icon(Icons.person),
                      // Bordure normale
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      // Bordure quand on focus
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2,
                        ),
                      ),
                      // Texte d'aide
                      helperText: 'Ex: Jean Dupont',
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ========================================
                  // WIDGET 2 : TEXTFIELD - Date
                  // ========================================
                  TextField(
                    controller: dateController,
                    // readOnly : empêcher l'édition directe
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Date',
                      prefixIcon: const Icon(Icons.calendar_today),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      helperText: 'Cliquez pour sélectionner',
                    ),
                    // onTap : que faire quand on clique
                    onTap: () async {
                      // Ouvrir un date picker
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(
                          const Duration(days: 365),
                        ),
                      );
                      // Si une date est sélectionnée
                      if (date != null) {
                        setState(() {
                          dateController.text =
                              '${date.day}/${date.month}/${date.year}';
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  // ========================================
                  // WIDGET 3 : TEXTFIELD - Heure
                  // ========================================
                  TextField(
                    controller: heureController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Heure',
                      prefixIcon: const Icon(Icons.access_time),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      helperText: 'Cliquez pour sélectionner',
                    ),
                    onTap: () async {
                      // Ouvrir un time picker
                      final time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      // Si une heure est sélectionnée
                      if (time != null) {
                        setState(() {
                          heureController.text =
                              '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 20),

                  // ========================================
                  // WIDGET 4 : ELEVATEDBUTTON - Bouton
                  // ========================================
                  SizedBox(
                    // Prendre toute la largeur disponible
                    width: double.infinity,
                    // Contrôler la hauteur
                    height: 50,
                    child: ElevatedButton(
                      onPressed: ajouterDemande,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // ========================================
                          // WIDGET 5 : ICON - Icône
                          // ========================================
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text('Créer une Demande'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ========================================
            // SECTION 2 : LISTE DES DEMANDES
            // ========================================
            Text(
              'Demandes Créées (${demandes.length})',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),

            // Afficher la liste ou un message vide
            if (demandes.isEmpty)
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox,
                      size: 64,
                      color: Colors.grey.shade300,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Aucune demande créée',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              )
            else
              // ========================================
              // WIDGET 6 : LISTVIEW - Liste
              // ========================================
              ListView.builder(
                // shrinkWrap : la liste n'occupe que la place nécessaire
                shrinkWrap: true,
                // Désactiver le scroll interne (géré par SingleChildScrollView)
                physics: const NeverScrollableScrollPhysics(),
                itemCount: demandes.length,
                itemBuilder: (context, index) {
                  final demande = demandes[index];
                  return DemandeTile(
                    demande: demande,
                    onDelete: () {
                      setState(() {
                        demandes.removeAt(index);
                      });
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

// ========================================
// MODÈLE DE DONNÉES
// ========================================
// Classe pour représenter une demande de RV
class DemandeRV {
  final String nom;
  final String date;
  final String heure;

  DemandeRV({
    required this.nom,
    required this.date,
    required this.heure,
  });
}

// ========================================
// WIDGET PERSONNALISÉ : Afficher une demande
// ========================================
class DemandeTile extends StatelessWidget {
  final DemandeRV demande;
  final VoidCallback onDelete;

  const DemandeTile({
    Key? key,
    required this.demande,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      // Card : conteneur avec ombre
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        // ListTile : ligne avec icône, titre, sous-titre
        leading: Icon(
          Icons.event_note,
          color: Colors.blue.shade600,
        ),
        title: Text(demande.nom),
        subtitle: Text('${demande.date} à ${demande.heure}'),
        trailing: IconButton(
          // Bouton pour supprimer
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
