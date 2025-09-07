import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/models/system_config_model.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_utils.dart';

/*final systemConfigFutureProvider = FutureProvider<SystemConfig?>((ref) async {
  var responseBody = await handleResponse(await getRequest(API.systemConfig));

  if (responseBody.isEmpty) {
    return null;
  }

  if (responseBody.runtimeType == int && responseBody > 206) {
    return null;
  }

  return SystemConfig.fromJson(responseBody);
});*/
