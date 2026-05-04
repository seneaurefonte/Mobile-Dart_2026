import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Todo List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TodoListPage(),
    );
  }
}

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  // Liste pour stocker nos tâches
  final List<Map<String, dynamic>> _todoList = [];
  
  // Contrôleur pour récupérer le texte saisi
  final TextEditingController _textController = TextEditingController();

  // Fonction pour ajouter une tâche
  void _addTodoItem(String task) {
    if (task.isNotEmpty) {
      setState(() {
        _todoList.add({
          'title': task,
          'isDone': false,
        });
      });
      _textController.clear(); // Efface le champ après ajout
    }
  }

  // Fonction pour changer l'état d'une tâche (terminée ou non)
  void _toggleTodoItem(int index) {
    setState(() {
      _todoList[index]['isDone'] = !_todoList[index]['isDone'];
    });
  }

  // Fonction pour supprimer une tâche
  void _removeTodoItem(int index) {
    setState(() {
      _todoList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Tâches'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Zone de saisie
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'Entrez une nouvelle tâche...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _addTodoItem(_textController.text),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          // Liste des tâches
          Expanded(
            child: ListView.builder(
              itemCount: _todoList.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: Checkbox(
                      value: _todoList[index]['isDone'],
                      onChanged: (bool? value) {
                        _toggleTodoItem(index);
                      },
                    ),
                    title: Text(
                      _todoList[index]['title'],
                      style: TextStyle(
                        decoration: _todoList[index]['isDone']
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: _todoList[index]['isDone'] ? Colors.grey : Colors.black,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => _removeTodoItem(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
