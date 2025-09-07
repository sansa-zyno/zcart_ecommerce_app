import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_payment_options_repository.dart';
import 'package:zcart/data/repository/payment_options_repository.dart';
import 'package:zcart/riverpod/notifier/payment_options_state_notifier.dart';
import 'package:zcart/riverpod/state/payment_options_state.dart';

final paymentOptionsRepositoryProvider = Provider<IPaymentOptionsRepository>((ref) => PaymentOptionsRepository());

final paymentOptionsNotifierProvider =
    StateNotifierProvider<PaymentOptionsNotifier, PaymentOptionsState>((ref) => PaymentOptionsNotifier(ref.watch(paymentOptionsRepositoryProvider)));
