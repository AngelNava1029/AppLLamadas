import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';

class DatabaseHelper {
  // Singleton: instancia única
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Getter del objeto Database (abre una sola vez)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('users.db');
    return _database!;
  }

  // Inicialización del archivo de base de datos
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Creación de la tabla
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');
  }

  // Inserta un nuevo usuario
  Future<int> insertUser(User user) async {
    final db = await instance.database;
    return await db.insert('users', user.toMap());
  }

  // Obtiene un usuario por email y contraseña
  Future<User?> getUser(String email, String password) async {
    final db = await instance.database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      final data = result.first;

      // Retorna una instancia real del modelo User
      return User(
        id: data['id'] != null ? data['id'] as int : null,
        username: data['username'] as String,
        email: data['email'] as String,
        password: data['password'] as String,
      );
    }
    return null;
  }

  // Cierra la base de datos (opcional pero buena práctica)
  Future close() async {
    final db = DatabaseHelper._database;
    db?.close();
  }
}
