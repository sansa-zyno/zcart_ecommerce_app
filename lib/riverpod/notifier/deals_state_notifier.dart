import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_deals_repository.dart';
import 'package:zcart/data/models/deals/deal_of_the_day_model.dart';
import 'package:zcart/data/models/deals/deals_under_the_price_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/deals_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';

class DealsUnderThePriceNotifier extends StateNotifier<DealsUnderThePriceState> {
  final IDealsRepository _iDealsRepository;

  DealsUnderThePriceNotifier(this._iDealsRepository) : super(const DealsUnderThePriceStateInitialState());

  Future<void> getAllDealsUnderThePrice() async {
    DealsUnderThePrice deals = DealsUnderThePrice(data: [
      Datum(
          id: 1,
          title: "Laptop 3",
          price: "\u20a6175,000",
          offerPrice: '\u20a6170,000',
          image: "assets/images/products/laptop3.jpg",
          slug: "laptop3",
          hasOffer: true,
          hotItem: true),
      Datum(
        id: 1,
        title: "Phone 3",
        price: "\u20a6140,000",
        offerPrice: '\u20a6120,000',
        image: "assets/images/products/phone3.jpg",
        slug: "phone3",
        hasOffer: true,
        hotItem: true,
      ),
      Datum(
        id: 1,
        title: "Cloth 3",
        price: "\u20a645,000",
        offerPrice: '\u20a640,000',
        image: "assets/images/products/cloth3.jpg",
        slug: "cloth3",
        hasOffer: true,
        hotItem: true,
      ),
      Datum(
        id: 1,
        title: "Shoe 3",
        price: "\u20a660,000",
        offerPrice: '\u20a650,000',
        image: "assets/images/products/shoe3.jpg",
        slug: "shoe3",
        hasOffer: true,
        hotItem: true,
      )
    ], meta: Meta(dealTitle: "Deal Under the Price"));
    try {
      state = const DealsUnderThePriceStateLoadingState();
      //final deals = await _iDealsRepository.fetchDealsUnderThePrice();
      state = DealsUnderThePriceStateLoadedState(deals);
    } on NetworkException {
      state = DealsUnderThePriceStateErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}

class DealOfTheDayNotifier extends StateNotifier<DealOfTheDayState> {
  final IDealsRepository _iDealsRepository;

  DealOfTheDayNotifier(this._iDealsRepository) : super(const DealOfTheDayStateInitialState());

  Future<void> getDealOfTheDay() async {
    DealOfTheDay deal = DealOfTheDay(
        data: Data(
            id: 1,
            title: "Laptop 1",
            price: "\u20a6250,000",
            images: [Image(path: "assets/images/products/laptop1.jpg")],
            slug: "laptop1",
            hasOffer: true,
            offerPrice: "230,000",
            keyFeatures: [""]));
    try {
      state = const DealOfTheDayStateLoadingState();
      //final deal = await _iDealsRepository.fetchDealOfTheDay();
      state = DealOfTheDayStateLoadedState(deal);
    } on NetworkException {
      state = DealOfTheDayStateErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
