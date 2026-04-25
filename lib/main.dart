import 'package:drift_fluter/database/app_database.dart';
import 'package:flutter/material.dart';

late AppDatabase appDatabase;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  appDatabase = AppDatabase();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Drift Tutorial",
      home: Scaffold(
        appBar: AppBar(title: Text("Home"), centerTitle: true),
        body: FutureBuilder(
          future: appDatabase.getAllUsers(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(child: CircularProgressIndicator.adaptive());
            }
            final users = snapshot.data;
            return ListView.builder(
              itemCount: users?.length,
              itemBuilder: (ctx, index) {
                return ListTile(title: Text(users![index].name));
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            appDatabase.inserUser(UsersCompanion.insert(name: "selva"));
            setState(() {});
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
