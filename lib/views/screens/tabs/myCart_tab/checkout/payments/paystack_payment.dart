import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_paystack/flutter_paystack.dart';
import 'package:zcart/helper/app_images.dart';
import 'package:zcart/riverpod/providers/provider.dart';
import 'package:zcart/riverpod/providers/wallet_provider.dart';

class PayStackPayment {
  BuildContext context;
  String publicKey;
  String currency;
  String email;
  int price;
  bool isWalletPayement;
  PayStackPayment({
    required this.context,
    required this.email,
    required this.price,
    required this.currency,
    required this.publicKey,
    required this.isWalletPayement,
  });

  final PaystackPlugin _payStackPlugin = PaystackPlugin();

  //initialize
  Future<void> _initialize() async {
    await _payStackPlugin.initialize(publicKey: publicKey);
  }

  //get reference
  String _getReference() {
    String platform;
    if (Platform.isIOS) {
      platform = 'iOS';
    } else {
      platform = 'Android';
    }

    return 'ChargedFrom${platform}_${DateTime.now().millisecondsSinceEpoch}';
  }

  //get payment UI
  PaymentCard _getCardFromUI() {
    // Using just the must-required parameters.
    return PaymentCard(
      number: "",
      cvc: "",
      expiryMonth: 0,
      expiryYear: 0,
    );
  }

  Future<bool> chargeCardAndMakePayment() async {
    return _initialize().then((_) async {
      Charge charge = Charge()
        ..email = email
        ..currency = currency
        ..amount = isWalletPayement ? price * 100 : price
        ..reference = _getReference()
        ..card = _getCardFromUI();

      CheckoutResponse response = await _payStackPlugin.checkout(context,
          charge: charge,
          fullscreen: false,
          method: CheckoutMethod.card,
          logo: Image.asset(
            AppImages.logo,
            width: 30,
          ));

      if (response.status) {
        debugPrint("Payment Successful");
        debugPrint(response.reference);
        debugPrint(response.toString());

        Map<String, String> paymentMeta = {
          "reference": response.reference!.toString(),
          "status": response.status.toString(),
          "method": response.method.toString(),
          "verify": response.verify.toString(),
        };

        String status = "paid";

        var checkoutNotifier = context.read(checkoutNotifierProvider.notifier);

        if (isWalletPayement) {
          context.read(walletDepositProvider).paymentMeta = paymentMeta;
          context.read(walletDepositProvider).paymentStatus = status;
        } else {
          checkoutNotifier.paymentMeta = paymentMeta;
          checkoutNotifier.paymentStatus = status;
        }

        return true;
      } else {
        debugPrint("Payment Failed");
        debugPrint(response.message);
        return false;
      }
    });
  }
}
