import 'package:graphql_flutter/graphql_flutter.dart';
import '../models/country_model.dart';
import '../config/graphql_config.dart';

class CountryService {

  static const String query = """
  {
    countries {
      code
      name
      emoji
      capital
      currency
    }
  }
  """;

  Future<List<Country>> getCountries() async {

    final client = GraphQLConfig.client.value;

    final result = await client.query(
      QueryOptions(
        document: gql(query),
      ),
    );

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    List data = result.data?['countries'];

    return data.map((e) => Country.fromJson(e)).toList();
  }
}
