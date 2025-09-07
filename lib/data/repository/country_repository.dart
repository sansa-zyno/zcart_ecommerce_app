import 'dart:convert';
import 'package:zcart/data/interface/i_country_repository.dart';
import 'package:http/http.dart';

class CountryRepository implements ICountryRepository {
  @override
  Future<String> getUserCountryCodeFromAPILookup() async {
    var result = await get(Uri.parse('https://www.iplocate.io/api/lookup'));
    var decodedJson = jsonDecode(result.body);
    return decodedJson["country_code"];
  }
}
