import 'package:zcart/data/models/address/payment_options_model.dart';

/*
* Payment options
*/
abstract class PaymentOptionsState {
  const PaymentOptionsState();
}

class PaymentOptionsInitialState extends PaymentOptionsState {
  const PaymentOptionsInitialState();
}

class PaymentOptionsLoadingState extends PaymentOptionsState {
  const PaymentOptionsLoadingState();
}

class PaymentOptionsLoadedState extends PaymentOptionsState {
  final List<PaymentOptions>? paymentOptions;

  const PaymentOptionsLoadedState(this.paymentOptions);
}

class PaymentOptionsErrorState extends PaymentOptionsState {
  final String message;

  const PaymentOptionsErrorState(this.message);
}
