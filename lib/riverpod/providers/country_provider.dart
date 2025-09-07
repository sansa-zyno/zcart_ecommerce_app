import 'package:country_calling_code_picker/country.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_country_repository.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/data/repository/country_repository.dart';
import 'package:zcart/translations/locale_keys.g.dart';

final countryProvider = ChangeNotifierProvider(
    (_) => CountryNotifier(countryRepository: CountryRepository()));

class CountryNotifier extends ChangeNotifier {
  final ICountryRepository countryRepository;

  //Country _selectedCountry = const Country('Bangladesh', 'BD', 'BD', '+880');
  Country _selectedCountry = const Country('Nigeria', 'NG', 'NG', '+234');

  CountryNotifier({required this.countryRepository});

  String getSelectedCountry() => _selectedCountry.callingCode;

  Future<String> getIPCountry() async {
    try {
      final ipCountry =
          await countryRepository.getUserCountryCodeFromAPILookup();
      return ipCountry;
    } on NetworkException {
      return LocaleKeys.something_went_wrong.tr();
    }
  }

  setCountry({required Country country}) {
    _selectedCountry = country;
    notifyListeners();
  }
}
