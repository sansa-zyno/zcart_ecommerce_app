import 'package:zcart/data/models/address/payment_options_model.dart';

//by me
abstract class IPaymentOptionsRepository {
  Future<List<PaymentOptions>?> fetchPaymentMethods({required String cartId});
}
