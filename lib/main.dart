import 'package:flutter/material.dart';
import 'database_helper.dart';

// Global variable for database helper
final dbHelper = DatabaseHelper();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dbHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SQFlite Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const DatabaseHomePage(),
    );
  }
}

class DatabaseHomePage extends StatefulWidget {
  const DatabaseHomePage({super.key});

  @override
  State<DatabaseHomePage> createState() => _DatabaseHomePageState();
}

class _DatabaseHomePageState extends State<DatabaseHomePage> {
  String _status = 'No operations yet.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SQLite Local Storage Demo'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.blue.shade100),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _status,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _insert,
                      icon: const Icon(Icons.add),
                      label: const Text('Insert'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _query,
                      icon: const Icon(Icons.list),
                      label: const Text('Query'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _update,
                      icon: const Icon(Icons.update),
                      label: const Text('Update'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _delete,
                      icon: const Icon(Icons.delete),
                      label: const Text('Delete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Text(
                  "👉 Check your Run console for printed results",
                  style: TextStyle(fontStyle: FontStyle.italic, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _insert() async {
    Map<String, dynamic> row = {
      DatabaseHelper.columnName: 'Bob',
      DatabaseHelper.columnAge: 23,
    };
    final id = await dbHelper.insert(row);
    debugPrint('Inserted row id: $id');
    setState(() {
      _status = 'Inserted row with id: $id';
    });
  }

  Future<void> _query() async {
    final allRows = await dbHelper.queryAllRows();
    debugPrint('Query all rows:');
    for (var row in allRows) {
      debugPrint(row.toString());
    }
    setState(() {
      _status = 'Fetched ${allRows.length} rows. See console output.';
    });
  }

  Future<void> _update() async {
    Map<String, dynamic> row = {
      DatabaseHelper.columnId: 1,
      DatabaseHelper.columnName: 'Mary',
      DatabaseHelper.columnAge: 32,
    };
    final rowsAffected = await dbHelper.update(row);
    debugPrint('Updated $rowsAffected row(s)');
    setState(() {
      _status = 'Updated $rowsAffected row(s).';
    });
  }

  Future<void> _delete() async {
    final id = await dbHelper.queryRowCount();
    final rowsDeleted = await dbHelper.delete(id);
    debugPrint('Deleted $rowsDeleted row(s): row $id');
    setState(() {
      _status = 'Deleted $rowsDeleted row(s): row $id';
    });
  }
}
