import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/models/deals/flash_deals_model.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_utils.dart';

final flashDealPluginProvider = FutureProvider<FlashDealsModel?>((ref) async {
  /*var responseBody =
      await handleResponse(await getRequest(API.flashDealPlugin));

  if (responseBody.isEmpty) {
    return null;
  }

  if (responseBody.runtimeType == int && responseBody > 206) {
    return null;
  }*/

  FlashDealsModel flashDealsModel = FlashDealsModel(featured: [
    Featured(
      id: 1,
      title: "Cloth 1",
      price: "\u20a625,000",
      image: "assets/images/products/cloth1.jpg",
      slug: "cloth1",
      hotItem: true,
      offerPrice: "\u20a620,000",
      hasOffer: true,
    ),
    Featured(
        id: 2,
        title: "Wristwatch 1",
        price: "\u20a630,000",
        image: "assets/images/products/wristwatch1.jpg",
        slug: "wristwatch1",
        hotItem: true,
        offerPrice: "\u20a625,000",
        hasOffer: true),
    Featured(
        id: 3,
        title: "Phone 2",
        price: "\u20a6150,000",
        image: "assets/images/products/phone2.jpg",
        slug: "phone2",
        hotItem: true,
        offerPrice: "\u20a6120,000",
        hasOffer: true)
  ], listings: [
    Featured(
        id: 4,
        title: "Phone 1",
        price: "\u20a699,000",
        image: "assets/images/products/phone1.jpg",
        slug: "phone1",
        hotItem: true,
        offerPrice: "\u20a690,000",
        hasOffer: true),
    Featured(
        id: 5,
        title: "Laptop 1",
        price: "\u20a6250,000",
        image: "assets/images/products/laptop1.jpg",
        slug: "laptop1",
        hotItem: true,
        offerPrice: "\u20a6230,000",
        hasOffer: true),
    Featured(
        id: 6,
        title: "Shoe 1",
        price: "\u20a630,000",
        image: "assets/images/products/shoe1.jpg",
        slug: "shoe1",
        hotItem: true,
        offerPrice: "\u20a625,000",
        hasOffer: true)
  ], meta: Meta(dealTitle: "Flash deals", endTime: DateTime(2023, 5)));

  //return FlashDealsModel.fromJson(responseBody);
  return flashDealsModel;
});

/*Future<bool> _pluginCheck(String pluginlsug) async {
  var responseBody = await handleResponse(
      await getRequest(API.checkPluginAvailability(pluginlsug)));

  if (responseBody.isEmpty) {
    return false;
  }

  if (responseBody.runtimeType == int && responseBody > 206) {
    return false;
  }

  return responseBody["data"] is bool ? responseBody["data"] : false;
}

final checkAppleLoginPluginProvider = FutureProvider<bool>((ref) async {
  final res = await _pluginCheck("apple-login");
  return res;
});

//Google Login Plugin Check
final checkGoogleLoginPluginProvider = FutureProvider<bool>((ref) async {
  final res = await _pluginCheck("google-login");
  return res;
});

//Facebook Login Plugin Check
final checkFacebookLoginPluginProvider = FutureProvider<bool>((ref) async {
  final res = await _pluginCheck("facebook-login");
  return res;
});

final checkPharmacyPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("pharmacy");
  return result;
});

final checkWalletPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("wallet");
  return result;
});

final checkOneCheckoutPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("checkout");
  return result;
});

//Check Guest Checkout Plugin
final checkGuestCheckoutPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("guestCheckout");
  return result;
});

//Check wishlist Plugin
final checkWishlistPluginProvider = FutureProvider<bool>((ref) async {
  //final result = await _pluginCheck("wishlist");
  return Future.value(true);
});

//Coupon Plugin Check
final checkCouponPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("coupons");
  return result;
});

//live chat plugin check
final checkLiveChatPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("livechat");
  return result;
});

//live chat plugin check
final checkOtpLoginPluginProvider = FutureProvider<bool>((ref) async {
  final result = await _pluginCheck("otp-login");
  return result;
});*/
