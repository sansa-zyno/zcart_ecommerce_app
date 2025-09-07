import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_cart_repository.dart';
import 'package:zcart/data/models/cart/cart_item_details_model.dart' as cartDetails;
import 'package:zcart/data/models/cart/cart_model.dart' as cart;
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/cart_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

int unitPrice1 = 99000;
int unitPrice2 = 25000;
int unitPrice3 = 30000;
int quantity1 = 1;
int quantity2 = 1;
int quantity3 = 1;

int unitPrice11 = 150000;
int unitPrice21 = 15000;
int unitPrice31 = 35000;
int quantity11 = 1;
int quantity21 = 1;
int quantity31 = 1;

int unitPrice111 = 250000;
int unitPrice211 = 23000;
int unitPrice311 = 3000;
int quantity111 = 1;
int quantity211 = 1;
int quantity311 = 1;

class CartNotifier extends StateNotifier<CartState> {
  final ICartRepository _iCartRepository;

  CartNotifier(this._iCartRepository) : super(const CartInitialState());

  Future<void> getCartList({int? updateCartID, int? updateListingID, int? updateQuantity}) async {
    if (updateCartID == 1) {
      if (updateListingID == 1) {
        quantity1 = updateQuantity!;
      } else if (updateListingID == 2) {
        quantity2 = updateQuantity!;
      } else {
        quantity3 = updateQuantity!;
      }
    } else if (updateCartID == 2) {
      if (updateListingID == 1) {
        quantity11 = updateQuantity!;
      } else if (updateListingID == 2) {
        quantity21 = updateQuantity!;
      } else {
        quantity31 = updateQuantity!;
      }
    } else if (updateCartID == 3) {
      if (updateListingID == 1) {
        quantity111 = updateQuantity!;
      } else if (updateListingID == 2) {
        quantity211 = updateQuantity!;
      } else {
        quantity311 = updateQuantity!;
      }
    } else {}
    List<cart.CartItem> cartList = [
      cart.CartItem(
        id: 1,
        customerId: '',
        ipAddress: '',
        shipTo: 1,
        shipToCountryId: 1,
        shipToStateId: 1,
        shippingZoneId: 1,
        shippingOptionId: 1,
        shippingAddress: '',
        billingAddress: '',
        shippingWeight: '',
        packagingId: 1,
        coupon: 1,
        total: '\u20a6${(unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)}',
        totalRaw: '${(unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)}',
        shipping: '\u20a6300',
        shippingRaw: '300',
        packaging: '\u20a6200',
        packagingRaw: '200',
        handling: '\u20a6200',
        handlingRaw: '200',
        taxrate: '0',
        taxes: '\u20a60',
        taxesRaw: '0',
        discount: '\u20a6100',
        discountRaw: '100',
        grandTotal: '\u20a6${((unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)) + 600}',
        grandTotalRaw: '${((unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)) + 600}',
        label: '',
        shop: cart.Shop(image: 'assets/images/brands/brand1.jpg', name: "ABC Shop", slug: ""),
        items: [
          cart.Item(
              id: 1,
              slug: 'phone1',
              quantity: quantity1,
              unitPrice: "\u20a6$unitPrice1",
              description: "",
              total: "\u20a6${unitPrice1 * quantity1}",
              image: "assets/images/products/phone1.jpg"),
          cart.Item(
              id: 2,
              slug: 'cloth1',
              quantity: quantity2,
              unitPrice: "\u20a6$unitPrice2",
              description: "",
              total: "\u20a6${unitPrice2 * quantity2}",
              image: "assets/images/products/cloth1.jpg"),
          cart.Item(
              id: 3,
              slug: 'shoe1',
              quantity: quantity3,
              unitPrice: "\u20a6$unitPrice3",
              description: "",
              total: "\u20a6${unitPrice3 * quantity3}",
              image: "assets/images/products/shoe1.jpg")
        ],
      ),
      cart.CartItem(
        id: 2,
        customerId: '',
        ipAddress: '',
        shipTo: 1,
        shipToCountryId: 1,
        shipToStateId: 1,
        shippingZoneId: 1,
        shippingOptionId: 1,
        shippingAddress: '',
        billingAddress: '',
        shippingWeight: '',
        packagingId: 1,
        coupon: 1,
        total: '\u20a6${(unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)}',
        totalRaw: '${(unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)}',
        shipping: '\u20a6300',
        shippingRaw: '300',
        packaging: '\u20a6200',
        packagingRaw: '200',
        handling: '\u20a6200',
        handlingRaw: '200',
        taxrate: '0',
        taxes: '\u20a60',
        taxesRaw: '0',
        discount: '\u20a6100',
        discountRaw: '100',
        grandTotal: '\u20a6${((unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)) + 600}',
        grandTotalRaw: '${((unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)) + 600}',
        label: '',
        shop: cart.Shop(image: "assets/images/brands/brand2.jpg", name: "JKL Shop", slug: ""),
        items: [
          cart.Item(
              id: 1,
              slug: 'phone2',
              quantity: quantity11,
              unitPrice: "\u20a6$unitPrice11",
              description: "",
              total: "\u20a6${(unitPrice11 * quantity11)}",
              image: "assets/images/products/phone2.jpg"),
          cart.Item(
              id: 2,
              slug: 'cloth2',
              quantity: quantity21,
              unitPrice: "\u20a6$unitPrice21",
              description: "",
              total: "\u20a6${(unitPrice21 * quantity21)}",
              image: "assets/images/products/cloth2.jpg"),
          cart.Item(
              id: 3,
              slug: 'shoe2',
              quantity: quantity31,
              unitPrice: "\u20a6$unitPrice31",
              description: "",
              total: "\u20a6${(unitPrice31 * quantity31)}",
              image: "assets/images/products/shoe2.jpg")
        ],
      ),
      cart.CartItem(
        id: 3,
        customerId: '',
        ipAddress: '',
        shipTo: 1,
        shipToCountryId: 1,
        shipToStateId: 1,
        shippingZoneId: 1,
        shippingOptionId: 1,
        shippingAddress: '',
        billingAddress: '',
        shippingWeight: '',
        packagingId: 1,
        coupon: 1,
        total: '\u20a6${(unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)}',
        totalRaw: '${(unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)}',
        shipping: '\u20a6300',
        shippingRaw: '300',
        packaging: '\u20a6200',
        packagingRaw: '200',
        handling: '\u20a6200',
        handlingRaw: '200',
        taxrate: '0',
        taxes: '\u20a60',
        taxesRaw: '0',
        discount: '\u20a6100',
        discountRaw: '100',
        grandTotal: '\u20a6${((unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)) + 600}',
        grandTotalRaw: '${((unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)) + 600}',
        label: '',
        shop: cart.Shop(image: "assets/images/brands/brand3.jpg", name: "XYZ Shop", slug: ""),
        items: [
          cart.Item(
              id: 1,
              slug: 'laptop1',
              quantity: quantity111,
              unitPrice: "\u20a6$unitPrice111",
              description: "",
              total: "\u20a6${(unitPrice111 * quantity111)}",
              image: "assets/images/products/laptop1.jpg"),
          cart.Item(
              id: 2,
              slug: 'laptop2',
              quantity: quantity211,
              unitPrice: "\u20a6$unitPrice211",
              description: "",
              total: "\u20a6${(unitPrice211 * quantity211)}",
              image: "assets/images/products/laptop2.jpg"),
          cart.Item(
              id: 3,
              slug: 'wristwatch1',
              quantity: quantity311,
              unitPrice: "\u20a6$unitPrice311",
              description: "",
              total: "\u20a6${(unitPrice311 * quantity311)}",
              image: "assets/images/products/wristwatch1.jpg")
        ],
      ),
    ];
    try {
      //state = CartLoadingState();
      //final cartList = await _iCartRepository.fetchCarts();
      state = CartLoadedState(cartList);
    } on NetworkException {
      state = CartErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> addToCart(
    BuildContext context,
    String slug, {
    int? quantity,
    int? shipTo,
    int? countryId,
    int? stateId,
    int? shippingOptionId,
    int? shippingZoneId,
  }) async {
    try {
      await _iCartRepository.addToCart(
        context,
        slug: slug,
        quantity: quantity,
        shipTo: shipTo,
        shippingOptionId: shippingOptionId,
        shippingZoneId: shippingZoneId,
        countryId: countryId,
        stateId: stateId,
      );
    } on NetworkException {
      state = CartErrorState(LocaleKeys.something_went_wrong.tr());
    }

    getCartList();
  }

  Future<void> updateCart(
    int item, {
    int? listingID,
    int? quantity,
    int? shipTo,
    int? countryId,
    int? stateId,
    int? shippingZoneId,
    int? shippingOptionId,
    int? packagingId,
  }) async {
    try {
      /* await _iCartRepository.updateCart(
          item: item,
          listingID: listingID,
          quantity: quantity,
          countryId: countryId,
          stateId: stateId,
          shipTo: shipTo,
          shippingZoneId: shippingZoneId,
          shippingOptionId: shippingOptionId,
          packagingId: packagingId);*/
      getCartList(
        updateCartID: item,
        updateListingID: listingID,
        updateQuantity: quantity,
      );
    } on NetworkException {
      state = CartErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> removeFromCart(cart, item) async {
    try {
      await _iCartRepository.removeCart(cartID: cart, listingID: item);
      getCartList();
    } on NetworkException {
      state = CartErrorState(LocaleKeys.something_went_wrong.tr());
      getCartList();
    }
  }
}

class CartItemDetailsNotifier extends StateNotifier<CartItemDetailsState> {
  final ICartRepository _iCartRepository;

  CartItemDetailsNotifier(this._iCartRepository) : super(const CartItemDetailsInitialState());

  Future<void> getCartItemDetails(cartId) async {
    try {
      //state = CartLoadingState();
      // final cartItemDetails = await _iCartRepository.fetchCartItemDetails(cartId);
      var cartItemDetails = cartDetails.CartItemDetailsModel();
      if (cartId == 1) {
        cartItemDetails = cartDetails.CartItemDetailsModel(
            data: cartDetails.CartItemDetails(
                id: 1,
                customerId: '',
                ipAddress: '',
                shipTo: 1,
                shipToCountryId: 1,
                shipToStateId: 1,
                shippingZoneId: 1,
                shippingOptionId: 1,
                shippingAddress: '',
                billingAddress: '',
                shippingWeight: '',
                packagingId: 1,
                coupon: 1,
                total: '\u20a6${(unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)}',
                totalRaw: '${(unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)}',
                shipping: '\u20a6300',
                shippingRaw: '300',
                packaging: '\u20a6200',
                packagingRaw: '200',
                handling: '\u20a6200',
                handlingRaw: '200',
                taxrate: '0',
                taxes: '\u20a60',
                taxesRaw: '0',
                discount: '\u20a6100',
                discountRaw: '100',
                grandTotal: '\u20a6${((unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)) + 600}',
                grandTotalRaw: '${((unitPrice1 * quantity1) + (unitPrice2 * quantity2) + (unitPrice3 * quantity3)) + 600}',
                label: '',
                shop: cartDetails.Shop(
                    id: 1,
                    name: 'ABC Shop',
                    slug: 'slug',
                    verified: true,
                    verifiedText: 'Verified',
                    rating: '5.0',
                    image: 'assets/images/brands/brand1.jpg',
                    contactNumber: '9076543213'),
                items: [
                  cartDetails.Item(
                      id: 1,
                      slug: 'phone1',
                      quantity: quantity1,
                      unitPrice: "\u20a6$unitPrice1",
                      description: "",
                      total: "\u20a6${unitPrice1 * quantity1}",
                      image: "assets/images/products/phone1.jpg"),
                  cartDetails.Item(
                      id: 2,
                      slug: 'cloth1',
                      quantity: quantity2,
                      unitPrice: "\u20a6$unitPrice2",
                      description: "",
                      total: "\u20a6${unitPrice2 * quantity2}",
                      image: "assets/images/products/cloth1.jpg"),
                  cartDetails.Item(
                      id: 3,
                      slug: 'shoe1',
                      quantity: quantity3,
                      unitPrice: "\u20a6$unitPrice3",
                      description: "",
                      total: "\u20a6${unitPrice3 * quantity3}",
                      image: "assets/images/products/shoe1.jpg")
                ]),
            meta: cartDetails.CartMeta(currency: '', countryCode: ''));
      } else if (cartId == 2) {
        cartItemDetails = cartDetails.CartItemDetailsModel(
            data: cartDetails.CartItemDetails(
                id: 2,
                customerId: '',
                ipAddress: '',
                shipTo: 1,
                shipToCountryId: 1,
                shipToStateId: 1,
                shippingZoneId: 1,
                shippingOptionId: 1,
                shippingAddress: '',
                billingAddress: '',
                shippingWeight: '',
                packagingId: 1,
                coupon: 1,
                total: '\u20a6${(unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)}',
                totalRaw: '${(unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)}',
                shipping: '\u20a6300',
                shippingRaw: '300',
                packaging: '\u20a6200',
                packagingRaw: '200',
                handling: '\u20a6200',
                handlingRaw: '200',
                taxrate: '0',
                taxes: '\u20a60',
                taxesRaw: '0',
                discount: '\u20a6100',
                discountRaw: '100',
                grandTotal: '\u20a6${((unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)) + 600}',
                grandTotalRaw: '${((unitPrice11 * quantity11) + (unitPrice21 * quantity21) + (unitPrice31 * quantity31)) + 600}',
                label: '',
                shop: cartDetails.Shop(
                    id: 1,
                    name: 'JKL Shop',
                    slug: 'slug',
                    verified: true,
                    verifiedText: 'Verified',
                    rating: '5.0',
                    image: 'assets/images/brands/brand2.jpg',
                    contactNumber: '9076543213'),
                items: [
                  cartDetails.Item(
                      id: 1,
                      slug: 'phone2',
                      quantity: quantity11,
                      unitPrice: "\u20a6$unitPrice11",
                      description: "",
                      total: "\u20a6${(unitPrice11 * quantity11)}",
                      image: "assets/images/products/phone2.jpg"),
                  cartDetails.Item(
                      id: 2,
                      slug: 'cloth2',
                      quantity: quantity21,
                      unitPrice: "\u20a6$unitPrice21",
                      description: "",
                      total: "\u20a6${(unitPrice21 * quantity21)}",
                      image: "assets/images/products/cloth2.jpg"),
                  cartDetails.Item(
                      id: 3,
                      slug: 'shoe2',
                      quantity: quantity31,
                      unitPrice: "\u20a6$unitPrice31",
                      description: "",
                      total: "\u20a6${(unitPrice31 * quantity31)}",
                      image: "assets/images/products/shoe2.jpg")
                ]),
            meta: cartDetails.CartMeta(currency: '', countryCode: ''));
      } else {
        cartItemDetails = cartDetails.CartItemDetailsModel(
            data: cartDetails.CartItemDetails(
                id: 3,
                customerId: '',
                ipAddress: '',
                shipTo: 1,
                shipToCountryId: 1,
                shipToStateId: 1,
                shippingZoneId: 1,
                shippingOptionId: 1,
                shippingAddress: '',
                billingAddress: '',
                shippingWeight: '',
                packagingId: 1,
                coupon: 1,
                total: '\u20a6${(unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)}',
                totalRaw: '${(unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)}',
                shipping: '\u20a6300',
                shippingRaw: '300',
                packaging: '\u20a6200',
                packagingRaw: '200',
                handling: '\u20a6200',
                handlingRaw: '200',
                taxrate: '0',
                taxes: '\u20a60',
                taxesRaw: '0',
                discount: '\u20a6100',
                discountRaw: '100',
                grandTotal: '\u20a6${((unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)) + 600}',
                grandTotalRaw: '${((unitPrice111 * quantity111) + (unitPrice211 * quantity211) + (unitPrice311 * quantity311)) + 600}',
                label: '',
                shop: cartDetails.Shop(
                    id: 1,
                    name: 'XYZ Shop',
                    slug: 'slug',
                    verified: true,
                    verifiedText: 'Verified',
                    rating: '5.0',
                    image: 'assets/images/brands/brand3.jpg',
                    contactNumber: '9076543213'),
                items: [
                  cartDetails.Item(
                      id: 1,
                      slug: 'laptop1',
                      quantity: quantity111,
                      unitPrice: "\u20a6$unitPrice111",
                      description: "",
                      total: "\u20a6${(unitPrice111 * quantity111)}",
                      image: "assets/images/products/laptop1.jpg"),
                  cartDetails.Item(
                      id: 2,
                      slug: 'laptop2',
                      quantity: quantity211,
                      unitPrice: "\u20a6$unitPrice211",
                      description: "",
                      total: "\u20a6${(unitPrice211 * quantity211)}",
                      image: "assets/images/products/laptop2.jpg"),
                  cartDetails.Item(
                      id: 3,
                      slug: 'wristwatch1',
                      quantity: quantity311,
                      unitPrice: "\u20a6$unitPrice311",
                      description: "",
                      total: "\u20a6${(unitPrice311 * quantity311)}",
                      image: "assets/images/products/wristwatch1.jpg")
                ]),
            meta: cartDetails.CartMeta(currency: '', countryCode: ''));
      }

      state = CartItemDetailsLoadedState(cartItemDetails);
    } on NetworkException {
      state = CartItemDetailsErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> updateCart(
    int item, {
    int? listingID,
    int? quantity,
    int? shipTo,
    int? countryId,
    int? stateId,
    int? shippingZoneId,
    int? shippingOptionId,
    int? packagingId,
  }) async {
    try {
      /* await _iCartRepository.updateCart(
          item: item,
          listingID: listingID,
          quantity: quantity,
          countryId: countryId,
          shipTo: shipTo,
          stateId: stateId,
          shippingZoneId: shippingZoneId,
          shippingOptionId: shippingOptionId,
          packagingId: packagingId);*/
      getCartItemDetails(item);
    } on NetworkException {
      state = CartItemDetailsErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
