import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_wishlist_repository.dart';
import 'package:zcart/data/models/wishlist/wish_list_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/wishlist_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

class WishListNotifier extends StateNotifier<WishListState> {
  final IWishListRepository _iWishListRepository;

  WishListNotifier(this._iWishListRepository) : super(const WishListInitialState());

  Future getWishList() async {
    List<WIshListItem> wishListItems = [
      WIshListItem(
        id: 1,
        slug: 'cloth1',
        title: "Cloth 1",
        price: "\u20a625,000",
        image: "assets/images/products/cloth1.jpg",
        discount: "20%",
        hasOffer: true,
        offerPrice: '\u20a620,000',
      ),
      WIshListItem(
          id: 1,
          slug: 'laptop3',
          title: "Laptop 3",
          price: '\u20a6230,000',
          image: "assets/images/products/laptop3.jpg",
          discount: "0.087%",
          hasOffer: true,
          offerPrice: '\u20a6210,000'),
      WIshListItem(
        id: 1,
        slug: 'shoe1',
        title: "Shoe 1",
        price: "\u20a630,000",
        image: "assets/images/products/shoe1.jpg",
        discount: "20%",
        hasOffer: true,
        offerPrice: "\u20a624,000",
      ),
      WIshListItem(
          id: 1,
          slug: 'wristwatch1',
          title: "Wristwatch 1",
          price: "\u20a630,000",
          image: "assets/images/products/wristwatch1.jpg",
          discount: "30%",
          hasOffer: true,
          offerPrice: '\u20a621,000'),
      WIshListItem(
          id: 1,
          slug: 'phone2',
          title: "Phone 2",
          price: "\u20a6150,000",
          image: "assets/images/products/phone2.jpg",
          discount: "40%",
          hasOffer: true,
          offerPrice: '\u20a690,000')
    ];
    try {
      //final wishListItems = await _iWishListRepository.fetchWishList();
      state = WishListLoadedState(wishListItems);
    } catch (e) {
      state = WishListErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future getMoreWishList() async {
    List<WIshListItem> wishListItems = [
      WIshListItem(
        id: 1,
        slug: 'cloth1',
        title: "Cloth 1",
        price: "\u20a625,000",
        image: "assets/images/products/cloth1.jpg",
        discount: "20%",
        hasOffer: true,
        offerPrice: '\u20a620,000',
      ),
      WIshListItem(
          id: 1,
          slug: 'laptop3',
          title: "Laptop 3",
          price: '\u20a6230,000',
          image: "assets/images/products/laptop3.jpg",
          discount: "0.087%",
          hasOffer: true,
          offerPrice: '\u20a6210,000'),
      WIshListItem(
        id: 1,
        slug: 'shoe1',
        title: "Shoe 1",
        price: "\u20a630,000",
        image: "assets/images/products/shoe1.jpg",
        discount: "20%",
        hasOffer: true,
        offerPrice: "\u20a624,000",
      ),
      WIshListItem(
          id: 1,
          slug: 'wristwatch1',
          title: "Wristwatch 1",
          price: "\u20a630,000",
          image: "assets/images/products/wristwatch1.jpg",
          discount: "30%",
          hasOffer: true,
          offerPrice: '\u20a621,000'),
      WIshListItem(
          id: 1,
          slug: 'phone2',
          title: "Phone 2",
          price: "\u20a6150,000",
          image: "assets/images/products/phone2.jpg",
          discount: "40%",
          hasOffer: true,
          offerPrice: '\u20a690,000')
    ];
    try {
      //final wishListItems = await _iWishListRepository.fetchMoreWishList();
      state = WishListLoadedState(wishListItems);
    } on NetworkException {
      state = WishListErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> addToWishList(String? slug, BuildContext context) async {
    try {
      await _iWishListRepository.addToWishList(slug, context);
      await getWishList();
    } on NetworkException {
      state = WishListErrorState(LocaleKeys.something_went_wrong.tr());
      await getWishList();
    }
  }

  Future<void> removeFromWishList(int? id) async {
    try {
      await _iWishListRepository.removeFromWishList(id);
      await getWishList();
    } on NetworkException {
      state = WishListErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
