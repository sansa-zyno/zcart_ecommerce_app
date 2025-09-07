/*import 'package:argon_buttons_flutter_fix/argon_buttons_flutter.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:zcart/data/controller/cart/coupon_controller.dart';
import 'package:zcart/riverpod/providers/address_provider.dart';
import 'package:zcart/riverpod/providers/dispute_provider.dart';
import 'package:zcart/riverpod/providers/order_provider.dart';
import 'package:zcart/riverpod/providers/user_provider.dart';
import 'package:zcart/riverpod/providers/wallet_provider.dart';
import 'package:zcart/riverpod/providers/wishlist_provider.dart';
import 'package:zcart/riverpod/state/state.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:zcart/views/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:zcart/views/shared_widgets/shared_widgets.dart';

class OTPVerificationScreen extends StatelessWidget {
  const OTPVerificationScreen({
    Key? key,
    required this.phone,
    this.nextScreen,
    required this.nextScreenId,
  }) : super(key: key);

  final String phone;
  final Widget? nextScreen;
  final String nextScreenId;

  @override
  Widget build(BuildContext context) {
    return ProviderListener<UserState>(
      provider: userNotifierProvider,
      onChange: (context, state) {
        if (state is OtpVerificationSuccessState) {
          context.read(ordersProvider.notifier).orders();
          context.read(wishListNotifierProvider.notifier).getWishList();
          context.read(disputesProvider.notifier).getDisputes();
          //context.read(couponsProvider.notifier).coupons();
          context.refresh(walletBalanceProvider);
          context.refresh(walletTransactionFutureProvider);
          context.refresh(getAddressFutureProvider);

          Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                  builder: (context) =>
                      BottomNavBar(selectedTabId: nextScreenId)),
              (route) => false);

          if (nextScreen != null) {
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (context) => nextScreen!));
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
            title: Text(
          LocaleKeys.verify_your_phone.tr(),
        )),
        body: Consumer(builder: (context, watch, child) {
          final authState = watch(userNotifierProvider);
          if (authState is UserLoadingState) {
            return const Center(
              child: LoadingWidget(),
            );
          } else {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height - 100,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    LocaleKeys.verify_your_phone.tr(),
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: Color.fromRGBO(13, 13, 30, 1),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    LocaleKeys.sent_you_a_code.tr(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color.fromRGBO(13, 13, 30, 1),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    phone,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color.fromRGBO(13, 13, 30, 1),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: PinCodeTextField(
                      // autoDisposeControllers: false,
                      cursorColor: Colors.black,
                      keyboardType: TextInputType.number,
                      appContext: context,
                      length: 6,
                      animationType: AnimationType.fade,
                      hintStyle: const TextStyle(color: Colors.red),
                      scrollPadding: const EdgeInsets.all(0),
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(10),
                        fieldHeight: 56,
                        fieldWidth: 55,
                        activeColor: Colors.white,
                        inactiveColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        selectedColor: Colors.black12,
                        activeFillColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        selectedFillColor: Colors.white,
                        inactiveFillColor: Colors.white,
                      ),
                      animationDuration: const Duration(milliseconds: 300),
                      enableActiveFill: true,
                      // errorAnimationController: authNotifier.errorController,
                      // controller: _pinController,
                      onCompleted: (pin) async {
                        context
                            .read(userNotifierProvider.notifier)
                            .otpVerify(phone, pin);
                      },
                      onChanged: (value) {},
                      beforeTextPaste: (text) {
                        return true;
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomButton(
                      buttonText: LocaleKeys.verify.tr(),
                      onTap: () async {
                        // if (_pinController.text.length > 3) {
                        //   context.read(userNotifierProvider.notifier).otpVerify(
                        //         widget.phone,
                        //         _pinController.text,
                        //       );
                        // }
                      }),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 100,
                    child: ArgonTimerButton(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      initialTimer: 60,
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      minWidth: MediaQuery.of(context).size.width,
                      elevation: 0,
                      borderRadius: 30.0,
                      child: Text(
                        LocaleKeys.resend_code.tr(),
                        style: Theme.of(context).textTheme.bodyText2,
                      ),
                      loader: (timeLeft) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              LocaleKeys.didnt_get_a_code.tr(),
                            ),
                            const SizedBox(width: 5),
                            Text("RESEND IN  $timeLeft s"),
                          ],
                        );
                      },
                      onTap: (startTimer, btnState) async {
                        if (btnState == ButtonState.Idle) {
                          context
                              .read(userNotifierProvider.notifier)
                              .otpLogin(phone);
                        }
                      },
                    ),
                  ),
                ],
              ),
            );
          }
        }),
      ),
    );
  }
}*/
