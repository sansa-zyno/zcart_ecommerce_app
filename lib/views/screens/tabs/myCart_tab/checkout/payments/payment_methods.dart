import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/models/address/address_model.dart';
import 'package:zcart/helper/constants.dart';
import 'package:zcart/helper/get_payment_method_creds.dart';
import 'package:zcart/riverpod/providers/provider.dart';
import 'package:zcart/riverpod/providers/wallet_provider.dart';
import 'package:zcart/views/screens/tabs/myCart_tab/checkout/custom_payment_card_screen.dart';
import 'package:zcart/views/screens/tabs/myCart_tab/checkout/payments/paypal_payment.dart';
import 'package:zcart/views/screens/tabs/myCart_tab/checkout/payments/paystack_payment.dart';
import 'package:zcart/views/screens/tabs/myCart_tab/checkout/payments/razorpay_payment.dart';

class PaymentMethods {
  PaymentMethods._();

  static Future<bool> pay(
    BuildContext context,
    String paymentMethodCode, {
    required String email,
    required String invoiceNumber,
    required int grandTotal,
    required String subtotal,
    required String taxes,
    required String shipping,
    required String handling,
    required String discount,
    required String packaging,
    required List<CartItemForPayment> cartItems,
    int? cartId,
    String? currency,
    int? shippingId,
    Addresses? address,
    bool isWalletDeposit = false,
  }) async {
    var checkoutNotifier = context.read(checkoutNotifierProvider.notifier);

    if (paymentMethodCode == stripe) {
      return await Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => CustomPaymentCardScreen(
                    amount: (grandTotal / 100).toString(),
                    payMentMethod: stripe,
                    cardHolderName: checkoutNotifier.cardHolderName ?? "",
                    cardNumber: checkoutNotifier.cardNumber ?? "",
                    expiryDate: checkoutNotifier.expMonth == null ? "" : "${checkoutNotifier.expMonth}/${checkoutNotifier.expYear}",
                    cvvCode: checkoutNotifier.cvc ?? "",
                  ))).then((value) {
        if (value != null && value is CreditCardResult) {
          if (isWalletDeposit) {
            context.read(walletDepositProvider).cardNumber = value.cardNumber;
            context.read(walletDepositProvider).expMonth = value.expMonth;
            context.read(walletDepositProvider).expYear = value.expYear;
            context.read(walletDepositProvider).cvc = value.cvc;
          } else {
            checkoutNotifier.cardHolderName = value.cardHolderName;
            checkoutNotifier.cardNumber = value.cardNumber;
            checkoutNotifier.expMonth = value.expMonth;
            checkoutNotifier.expYear = value.expYear;
            checkoutNotifier.cvc = value.cvc;
          }

          debugPrint("Card Details: ${value.cardNumber}");

          return true;
        } else {
          return false;
        }
      });
    } else if (paymentMethodCode == paystack) {
      final result = await getPaymentMethodCreds(
        paystack,
        requestBody: cartId != null ? {"cart_id": cartId.toString()} : null,
      );

      if (result == null) {
        return false;
      } else {
        return await PayStackPayment(
          context: context,
          isWalletPayement: isWalletDeposit,
          email: email,
          price: grandTotal,
          currency: currency ?? "ZAR",
          publicKey: result,
        ).chargeCardAndMakePayment().then((value) => value);
      }
    } else if (paymentMethodCode == paypal) {
      final paymentGatewayResult = await getPaymentMethodCreds(
        paypal,
        requestBody: cartId != null ? {"cart_id": cartId.toString()} : null,
      );
      if (paymentGatewayResult == null || (paymentGatewayResult!["client_id"] == null || paymentGatewayResult!["secret"] == null)) {
        return false;
      } else {
        Map<String, dynamic>? result = await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (BuildContext context) => PayPalPayment(
              address: address,
              isWalletPayment: isWalletDeposit,
              invoiceNumber: invoiceNumber,
              clientId: paymentGatewayResult!["client_id"],
              clientSecret: paymentGatewayResult!["secret"],
              isSandbox: paymentGatewayResult!["sandbox"],
              currency: currency ?? "USD",
              discount: discount,
              email: email,
              grandTotal: grandTotal / 100,
              handling: handling,
              packaging: packaging,
              shipping: shipping,
              subtotal: (double.parse(subtotal) / 100).toString(),
              taxes: taxes,
              cartId: cartId,
              cartItems: cartItems,
            ),
          ),
        );

        if (isWalletDeposit) {
          context.read(walletDepositProvider).paymentStatus = result?["status"];
          context.read(walletDepositProvider).paymentMeta = result?["paymentMeta"];
        } else {
          checkoutNotifier.paymentStatus = result?["status"];
          checkoutNotifier.paymentMeta = result?["paymentMeta"];
        }

        debugPrint("Payment Result: $result");

        return result?["success"] ?? false;
      }
    } else if (paymentMethodCode == razorpay) {
      final paymentResult = await getPaymentMethodCreds(
        razorpay,
        requestBody: cartId != null ? {"cart_id": cartId.toString()} : null,
      );
      if (paymentResult == null || (paymentResult["api_key"] == null || paymentResult["secret"] == null)) {
        return false;
      } else {
        if (cartId != null && address != null) {
          Map<String, dynamic>? result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) => RazorpayPayment(
                email: email,
                address: address,
                apiKey: paymentResult["api_key"],
                secretKey: paymentResult["secret"],
                cartItems: cartItems,
                currency: currency ?? "INR",
                grandTotal: grandTotal,
                cartId: cartId.toString(),
              ),
            ),
          );

          checkoutNotifier.paymentStatus = result?["status"];
          checkoutNotifier.paymentMeta = result?["paymentMeta"];

          debugPrint("Payment Result: $result");
          return result?["success"] ?? false;
        } else {
          return false;
        }
      }
    } else if (paymentMethodCode == cod || paymentMethodCode == wire || paymentMethodCode == zcartWallet) {
      return true;
    }
    return false;
  }
}

class CartItemForPayment {
  String name;
  String description;
  int quantity;
  String price;
  String sku;
  CartItemForPayment({
    required this.name,
    required this.description,
    required this.quantity,
    required this.price,
    required this.sku,
  });
}
