import 'package:flutter/material.dart';
import '../models/rest_country_model.dart';
import '../services/rest_country_service.dart';
import '../widgets/rest_country_card.dart';

/// Lista de países vía REST API con diseño en grid y tema ámbar.
class RestCountriesScreen extends StatefulWidget {
  const RestCountriesScreen({super.key});

  @override
  State<RestCountriesScreen> createState() => _RestCountriesScreenState();
}

class _RestCountriesScreenState extends State<RestCountriesScreen> {
  final RestCountryService _service = RestCountryService();
  late Future<List<RestCountry>> _countries;

  @override
  void initState() {
    super.initState();
    _countries = _service.getCountries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Countries REST'),
        backgroundColor: Colors.amber.shade700,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<RestCountry>>(
        future: _countries,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 48, color: Colors.amber.shade700),
                    const SizedBox(height: 16),
                    Text(
                      'Error al cargar países',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                  ],
                ),
              ),
            );
          }
          final data = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) => RestCountryCard(country: data[index]),
          );
        },
      ),
    );
  }
}
