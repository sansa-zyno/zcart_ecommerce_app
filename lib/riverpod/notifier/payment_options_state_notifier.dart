import 'package:zcart/data/interface/i_payment_options_repository.dart';
import 'package:zcart/data/models/address/payment_options_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/helper/constants.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/riverpod/state/payment_options_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

class PaymentOptionsNotifier extends StateNotifier<PaymentOptionsState> {
  final IPaymentOptionsRepository _iPaymentOptionsRepository;

  PaymentOptionsNotifier(this._iPaymentOptionsRepository) : super(const PaymentOptionsInitialState());

  Future fetchPaymentMethod({required String cartId}) async {
    try {
      state = const PaymentOptionsLoadingState();
      /* final paymentOptions =
          await _iAddressRepository.fetchPaymentMethods(cartId: cartId);*/
      final paymentOptions = [
        PaymentOptions(id: 1, order: 1, type: cod, code: cod, name: cod),
        PaymentOptions(id: 2, order: 2, type: wire, code: wire, name: wire),
        PaymentOptions(id: 3, order: 3, type: stripe, code: stripe, name: stripe),
        PaymentOptions(id: 4, order: 4, type: paystack, code: paystack, name: paystack),
        PaymentOptions(id: 5, order: 5, type: paypal, code: paypal, name: paypal),
        PaymentOptions(id: 6, order: 6, type: razorpay, code: razorpay, name: razorpay),
        PaymentOptions(id: 7, order: 7, type: zcartWallet, code: zcartWallet, name: zcartWallet)
      ];
      state = PaymentOptionsLoadedState(paymentOptions);
    } on NetworkException {
      state = PaymentOptionsErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
