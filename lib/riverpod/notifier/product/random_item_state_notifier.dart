import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_product_repository.dart';
import 'package:zcart/data/models/product/product_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/product/random_item_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:zcart/translations/locale_keys.g.dart';

class RandomItemNotifier extends StateNotifier<RandomItemState> {
  final IRandomItemRepository _iRandomItemRepository;

  RandomItemNotifier(this._iRandomItemRepository) : super(const RandomItemInitialState());

  Future<void> getRandomItems() async {
    List<ProductList> randomItemList = [
      ProductList(
        id: 1,
        title: "Phone 1",
        price: "\u20a699,000",
        image: "assets/images/products/phone1.jpg",
        slug: "phone1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a690,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Laptop 1",
        price: "\u20a6250,000",
        image: "assets/images/products/laptop1.jpg",
        slug: "laptop1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a6220,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Shoe 1",
        price: "\u20a630,000",
        image: "assets/images/products/shoe1.jpg",
        slug: "shoe1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a625,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Cloth 1",
        price: "\u20a625,000",
        image: "assets/images/products/cloth1.jpg",
        slug: "cloth1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a620,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Wristwatch 1",
        price: "\u20a630,000",
        image: "assets/images/products/wristwatch1.jpg",
        slug: "wristwatch1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a625,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Phone 2",
        price: "\u20a6150,000",
        image: "assets/images/products/phone2.jpg",
        slug: "phone2",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a6120,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Laptop 2",
        price: "\u20a6230,000",
        image: "assets/images/products/laptop2.jpg",
        slug: "laptop2",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a6200,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Shoe 2",
        price: "\u20a635,000",
        image: "assets/images/products/shoe2.jpg",
        slug: "shoe2",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a630,000',
        condition: 'New',
      ),
    ];
    try {
      state = const RandomMoreItemLoadingState();

      //final randomItemList = await _iRandomItemRepository.fetchRandomItems();
      state = RandomItemLoadedState(randomItemList, loading: false);
    } on NetworkException {
      state = RandomItemErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> getMoreRandomItems() async {
    List<ProductList> randomItemList = [
      ProductList(
        id: 1,
        title: "Phone 1",
        price: "\u20a699,000",
        image: "assets/images/products/phone1.jpg",
        slug: "phone1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a690,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Laptop 1",
        price: "\u20a6250,000",
        image: "assets/images/products/laptop1.jpg",
        slug: "laptop1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a6220,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Shoe 1",
        price: "\u20a630,000",
        image: "assets/images/products/shoe1.jpg",
        slug: "shoe1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a625,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Cloth 1",
        price: "\u20a625,000",
        image: "assets/images/products/cloth1.jpg",
        slug: "cloth1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a620,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Wristwatch 1",
        price: "\u20a630,000",
        image: "assets/images/products/wristwatch1.jpg",
        slug: "wristwatch1",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a625,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Phone 2",
        price: "\u20a6150,000",
        image: "assets/images/products/phone2.jpg",
        slug: "phone2",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a6120,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Laptop 2",
        price: "\u20a6230,000",
        image: "assets/images/products/laptop2.jpg",
        slug: "laptop2",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a6200,000',
        condition: 'New',
      ),
      ProductList(
        id: 1,
        title: "Shoe 2",
        price: "\u20a635,000",
        image: "assets/images/products/shoe2.jpg",
        slug: "shoe2",
        hotItem: true,
        hasOffer: true,
        offerPrice: '\u20a630,000',
        condition: 'New',
      ),
    ];
    try {
      if (state is RandomItemLoadedState) {
        state = (state as RandomItemLoadedState).copyWith(loading: true);
      }
      //final randomItemList =await _iRandomItemRepository.fetchMoreRandomItems();
      state = RandomItemLoadedState(randomItemList);
    } on NetworkException {
      state = RandomItemErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
