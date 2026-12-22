import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../constants.dart';
import '../models/user.dart';

class DatabaseHelper {
  Future<Database> openUsersDatabase() async {
    String path = join(await getDatabasesPath(), kDatabaseName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE $kUsersTable ('
          'id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'name TEXT, age INTEGER, dob TEXT, gender TEXT, '
          'email TEXT UNIQUE, password TEXT)',
        );
      },
    );
  }

  Future<void> insertUser(User user) async {
    Database db = await openUsersDatabase();
    await db.insert(kUsersTable, user.toMap());
  }

  Future<bool> emailExists(String email) async {
    Database db = await openUsersDatabase();
    List<Map<String, Object?>> rows = await db.query(
      kUsersTable,
      where: 'email = ?',
      whereArgs: [email],
    );
    return rows.isNotEmpty;
  }

  Future<User?> findUser(String email, String password) async {
    Database db = await openUsersDatabase();
    List<Map<String, Object?>> rows = await db.query(
      kUsersTable,
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (rows.isEmpty) {
      return null;
    }
    return User.fromMap(rows.first);
  }

  Future<List<User>> getAllUsers() async {
    Database db = await openUsersDatabase();
    List<Map<String, Object?>> rows = await db.query(kUsersTable);

    List<User> users = [];
    for (Map<String, Object?> row in rows) {
      users.add(User.fromMap(row));
    }
    return users;
  }
}
