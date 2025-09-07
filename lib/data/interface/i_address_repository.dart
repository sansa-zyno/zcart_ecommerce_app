import 'package:zcart/data/models/address/country_model.dart';
import 'package:zcart/data/models/address/states_model.dart';

abstract class IAddressRepository {
  Future<List<Countries>?> fetchCountries();

  Future<List<States>?> fetchStates(int? countryId);
}
