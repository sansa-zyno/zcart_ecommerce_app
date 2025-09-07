import 'dart:convert';
import 'dart:io';
import 'package:encrypt/encrypt.dart';
import 'package:http/http.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:zcart/config/config.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_utils.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

Future<dynamic> getPaymentMethodCreds(String paymentMethodCode,
    {Map<String, String>? requestBody}) async {
  final String code = paymentMethodCode;

  Map<String, String>? headers = {
    HttpHeaders.acceptHeader: 'application/json; charset=utf-8',
    "APPKEY": MyConfig.zcartApiKey,
  };
  final uri = Uri.parse(API.base + API.paymentMethodCredential(code));

  try {
    var responseBody = await handleResponse(await post(
      uri,
      body: requestBody,
      headers: headers,
    ));

    if (responseBody is int && responseBody > 206) {
      return null;
    }
    if (responseBody is String) {
      toast(LocaleKeys.something_went_wrong.tr());
      return null;
    }

    return jsonDecode(getDecryptedData(responseBody["data"]))?["config"];

//    print("getPaymentMethodCreds: ${_data}");
  } catch (e) {
    rethrow;
  }
}

String getDecryptedData(String encryptedData) {
  try {
    final key = Key.fromUtf8(MyConfig.zcartSecretKey);
    final iv = IV.fromUtf8(MyConfig.zcartIV);
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final encrypted = Encrypted.fromBase64(encryptedData);
    final decrypted = encrypter.decrypt(encrypted, iv: iv);
    return decrypted.toString();
  } catch (e) {
    rethrow;
  }
}
