import 'package:zcart/data/interface/i_address_repository.dart';
import 'package:zcart/data/models/address/country_model.dart';
import 'package:zcart/data/models/address/states_model.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/data/network/network_utils.dart';

class AddressRepository implements IAddressRepository {
  @override
  Future<List<Countries>?> fetchCountries() async {
    dynamic responseBody;
    CountryModel countryModel;
    try {
      responseBody = await handleResponse(await getRequest(API.countries, bearerToken: true));
      countryModel = CountryModel.fromJson(responseBody);
    } catch (e) {
      throw NetworkException();
    }
    if (responseBody.runtimeType == int && responseBody > 206) {
      throw NetworkException();
    }
    return countryModel.data;
  }

  @override
  Future<List<States>?> fetchStates(int? countryId) async {
    dynamic responseBody;
    StatesModel statesModel;
    try {
      responseBody = await handleResponse(await getRequest(API.states(countryId), bearerToken: true));
      statesModel = StatesModel.fromJson(responseBody);
    } catch (e) {
      throw NetworkException();
    }
    if (responseBody.runtimeType == int && responseBody > 206) {
      throw NetworkException();
    }
    return statesModel.data;
  }
}
