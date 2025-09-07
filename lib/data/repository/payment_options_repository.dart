import 'package:zcart/data/interface/i_payment_options_repository.dart';
import 'package:zcart/data/models/address/payment_options_model.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/data/network/network_utils.dart';

//by me
class PaymentOptionsRepository implements IPaymentOptionsRepository {
  @override
  Future<List<PaymentOptions>?> fetchPaymentMethods({required String cartId}) async {
    dynamic responseBody;
    PaymentOptionsModel paymentOptionsModel;
    try {
      responseBody = await handleResponse(await getRequest(
        API.paymentOptions(cartId), /*bearerToken: true*/
      ));
      paymentOptionsModel = PaymentOptionsModel.fromJson(responseBody);
    } catch (e) {
      throw NetworkException();
    }
    if (responseBody.runtimeType == int) {
      if (responseBody > 206) {
        throw NetworkException();
      }
    }
    return paymentOptionsModel.data;
  }
}
