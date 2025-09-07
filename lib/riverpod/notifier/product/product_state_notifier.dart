import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_product_repository.dart';
import 'package:zcart/data/models/product/product_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:zcart/riverpod/state/product/product_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';

class ProductListNotifier extends StateNotifier<ProductListState> {
  final IProductRepository _iProductRepository;

  ProductListNotifier(this._iProductRepository) : super(const ProducListtInitialState());

  Future<void> getProductList(String slug) async {
    await Future.delayed(const Duration(milliseconds: 100));
    List<ProductList> productDetails = [];
    if (slug.contains('laptop')) {
      productDetails = [
        ProductList(
            id: 1,
            title: "Laptop 1",
            price: "\u20a699,000",
            image: "assets/images/products/laptop1.jpg",
            slug: "laptop1",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a690,000'),
        ProductList(
            id: 1,
            title: "Laptop 2",
            price: "\u20a6250,000",
            image: "assets/images/products/laptop2.jpg",
            slug: "laptop2",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6220,000'),
        ProductList(
            id: 1,
            title: "Laptop 3",
            price: "\u20a6230,000",
            image: "assets/images/products/laptop3.jpg",
            slug: "laptop3",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6210,000'),
        ProductList(
            id: 1,
            title: "Laptop 4",
            price: "\u20a6210,000",
            image: "assets/images/products/laptop4.jpg",
            slug: "laptop4",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6180,000'),
        ProductList(
            id: 1,
            title: "Laptop 5",
            price: "\u20a6230,000",
            image: "assets/images/products/laptop5.jpg",
            slug: "laptop5",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6200,000'),
      ];
    } else if (slug.contains('phone')) {
      productDetails = [
        ProductList(
            id: 1,
            title: "Phone 1",
            price: "\u20a699,000",
            image: "assets/images/products/phone1.jpg",
            slug: "phone1",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a690,000'),
        ProductList(
            id: 1,
            title: "Phone 2",
            price: "\u20a6250,000",
            image: "assets/images/products/phone2.jpg",
            slug: "phone2",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6220,000'),
        ProductList(
            id: 1,
            title: "Phone 3",
            price: "\u20a6230,000",
            image: "assets/images/products/phone3.jpg",
            slug: "phone3",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6210,000'),
        ProductList(
            id: 1,
            title: "Phone 4",
            price: "\u20a6210,000",
            image: "assets/images/products/phone4.jpg",
            slug: "phone4",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6180,000'),
        ProductList(
            id: 1,
            title: "Phone 5",
            price: "\u20a6230,000",
            image: "assets/images/products/phone5.jpg",
            slug: "phone5",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6200,000'),
      ];
    } else if (slug.contains('cloth')) {
      productDetails = [
        ProductList(
            id: 1,
            title: "Cloth 1",
            price: "\u20a699,000",
            image: "assets/images/products/cloth1.jpg",
            slug: "cloth1",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a690,000'),
        ProductList(
            id: 1,
            title: "Cloth 2",
            price: "\u20a6250,000",
            image: "assets/images/products/cloth2.jpg",
            slug: "cloth2",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6220,000'),
        ProductList(
            id: 1,
            title: "Cloth 3",
            price: "\u20a6230,000",
            image: "assets/images/products/cloth3.jpg",
            slug: "cloth3",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6210,000'),
        ProductList(
            id: 1,
            title: "Cloth 4",
            price: "\u20a6210,000",
            image: "assets/images/products/cloth4.jpg",
            slug: "cloth4",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6180,000'),
        ProductList(
            id: 1,
            title: "Cloth 5",
            price: "\u20a6230,000",
            image: "assets/images/products/cloth5.jpg",
            slug: "cloth5",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6200,000'),
      ];
    } else if (slug.contains('shoe')) {
      productDetails = [
        ProductList(
            id: 1,
            title: "Shoe 1",
            price: "\u20a699,000",
            image: "assets/images/products/shoe1.jpg",
            slug: "shoe1",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a690,000'),
        ProductList(
            id: 1,
            title: "Shoe 2",
            price: "\u20a6250,000",
            image: "assets/images/products/shoe2.jpg",
            slug: "shoe2",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6220,000'),
        ProductList(
            id: 1,
            title: "Shoe 3",
            price: "\u20a6230,000",
            image: "assets/images/products/shoe3.jpg",
            slug: "shoe3",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6210,000'),
        ProductList(
            id: 1,
            title: "Shoe 4",
            price: "\u20a6210,000",
            image: "assets/images/products/shoe4.jpg",
            slug: "shoe4",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6180,000'),
        ProductList(
            id: 1,
            title: "Shoe 5",
            price: "\u20a6230,000",
            image: "assets/images/products/shoe5.jpg",
            slug: "shoe5",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6200,000'),
      ];
    } else {
      productDetails = [
        ProductList(
            id: 1,
            title: "Wristwatch 1",
            price: "\u20a699,000",
            image: "assets/images/products/wristwatch1.jpg",
            slug: "wristwatch1",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a690,000'),
        ProductList(
            id: 1,
            title: "Wristwatch 2",
            price: "\u20a6250,000",
            image: "assets/images/products/wristwatch2.jpg",
            slug: "wristwatch2",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6220,000'),
        ProductList(
            id: 1,
            title: "Wristwatch 3",
            price: "\u20a6230,000",
            image: "assets/images/products/wristwatch3.jpg",
            slug: "wristwatch3",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6210,000'),
        ProductList(
            id: 1,
            title: "Wristwatch 4",
            price: "\u20a6210,000",
            image: "assets/images/products/wristwatch4.jpg",
            slug: "wristwatch4",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6180,000'),
        ProductList(
            id: 1,
            title: "Wristwatch 5",
            price: "\u20a6230,000",
            image: "assets/images/products/wristwatch5.jpg",
            slug: "wristwatch5",
            hotItem: true,
            hasOffer: true,
            offerPrice: '\u20a6200,000'),
      ];
    }

    try {
      state = const ProductListLoadingState();
      //final productDetails = await _iProductRepository.fetchProductList(slug);
      state = ProductListLoadedState(productDetails);
    } on NetworkException {
      state = ProductListErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> getMoreProductList() async {
    List<ProductList> productDetails = [];
    try {
      //state = RandomMoreItemLoadingState();
      //final productDetails = await _iProductRepository.fetchMoreProductList();
      state = ProductListLoadedState(productDetails);
    } on NetworkException {
      state = ProductListErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
