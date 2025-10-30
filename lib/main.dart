import 'package:flutter/material.dart';
import 'database_helper.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CRUD SQLite',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const UserPage(),
    );
  }
}

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  _UserPageState createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final dbHelper = DatabaseHelper();
  List<Map<String, dynamic>> users = [];

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    refreshUsers();
  }

  void refreshUsers() async {
    final data = await dbHelper.getUsers();
    setState(() {
      users = data;
    });
    print('Usuarios: $users'); // Para debug
  }

  void addUser() async {
    if (nameController.text.isEmpty || ageController.text.isEmpty) return;

    int id = await dbHelper.insertUser({
      'name': nameController.text,
      'age': int.parse(ageController.text),
    });
    print('Usuario insertado con id: $id');

    nameController.clear();
    ageController.clear();
    refreshUsers();
  }

  void updateUser(int id) {
    final user = users.firstWhere((u) => u['id'] == id);
    nameController.text = user['name'];
    ageController.text = user['age'].toString();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Actualizar usuario'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(controller: ageController, decoration: const InputDecoration(labelText: 'Edad'), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await dbHelper.updateUser({
                'id': id,
                'name': nameController.text,
                'age': int.parse(ageController.text),
              });
              nameController.clear();
              ageController.clear();
              Navigator.pop(context);
              refreshUsers();
            },
            child: const Text('Guardar'),
          ),
          TextButton(
            onPressed: () {
              nameController.clear();
              ageController.clear();
              Navigator.pop(context);
            },
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  void deleteUser(int id) async {
    await dbHelper.deleteUser(id);
    refreshUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD SQLite')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: ageController,
                    decoration: const InputDecoration(labelText: 'Edad'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: addUser),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: users.isEmpty
                ? const Center(child: Text('No hay usuarios'))
                : ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (_, index) {
                      final user = users[index];
                      return ListTile(
                        title: Text(user['name']),
                        subtitle: Text('Edad: ${user['age']}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(icon: const Icon(Icons.edit), onPressed: () => updateUser(user['id'])),
                            IconButton(icon: const Icon(Icons.delete), onPressed: () => deleteUser(user['id'])),
                          ],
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
