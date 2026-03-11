import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'config/graphql_config.dart';
import 'screens/api_selector_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await initHiveForFlutter();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  MyApp({super.key});

  final client = GraphQLConfig.client;

  @override
  Widget build(BuildContext context) {

    return GraphQLProvider(
      client: client,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'REST & GraphQL Countries',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const ApiSelectorScreen(),
      ),
    );
  }
}
