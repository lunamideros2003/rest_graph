import 'package:flutter/material.dart';
import '../models/country_model.dart';
import '../screens/country_detail_screen.dart';

class CountryCard extends StatelessWidget {

  final Country country;

  const CountryCard({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Text(
          country.emoji,
          style: const TextStyle(fontSize: 30),
        ),
        title: Text(country.name),
        subtitle: Text(country.capital),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CountryDetailScreen(country: country),
            ),
          );
        },
      ),
    );
  }
}
