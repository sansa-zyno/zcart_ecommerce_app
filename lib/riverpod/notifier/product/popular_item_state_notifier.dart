import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_product_repository.dart';
import 'package:zcart/data/models/product/product_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/product/popular_item_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:zcart/translations/locale_keys.g.dart';

class PopularItemNotifier extends StateNotifier<PopularItemState> {
  final IPopularItemRepository _iPopularItemRepository;

  PopularItemNotifier(this._iPopularItemRepository) : super(const PopularItemInitialState());

  Future<void> getPopularItem() async {
    List<ProductList> popularItems = [
      ProductList(
        id: 1,
        title: "Phone 1",
        price: "\u20a699,000",
        offerPrice: '\u20a690,000',
        image: "assets/images/products/phone1.jpg",
        slug: "phone1",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Laptop 1",
        price: "\u20a6250,000",
        offerPrice: '\u20a6200,000',
        image: "assets/images/products/laptop1.jpg",
        slug: "laptop1",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Shoe 1",
        price: "\u20a630,000",
        offerPrice: '\u20a625,000',
        image: "assets/images/products/shoe1.jpg",
        slug: "shoe1",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Cloth 1",
        price: "\u20a625,000",
        offerPrice: '\u20a620,000',
        image: "assets/images/products/cloth1.jpg",
        slug: "cloth1",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Wristwatch 1",
        price: "\u20a630,000",
        offerPrice: '\u20a625,000',
        image: "assets/images/products/wristwatch1.jpg",
        slug: "wristwatch1",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Phone 2",
        price: "\u20a6150,000",
        offerPrice: '\u20a6130,000',
        image: "assets/images/products/phone2.jpg",
        slug: "phone2",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Laptop 2",
        price: "\u20a6230,000",
        offerPrice: '\u20a6200,000',
        image: "assets/images/products/laptop2.jpg",
        slug: "laptop2",
        hotItem: true,
        hasOffer: true,
      ),
      ProductList(
        id: 1,
        title: "Shoe 2",
        price: "\u20a635,000",
        offerPrice: '\u20a630,000',
        image: "assets/images/products/shoe2.jpg",
        slug: "shoe2",
        hotItem: true,
        hasOffer: true,
      ),
    ];
    try {
      state = const PopularItemLoadingState();
      //final popularItems = await _iPopularItemRepository.fetchPopularItems();
      state = PopularItemLoadedState(popularItems);
    } on NetworkException {
      state = PopularItemErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
