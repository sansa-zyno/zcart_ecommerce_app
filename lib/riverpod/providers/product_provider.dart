import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_product_repository.dart';
import 'package:zcart/data/models/address/packaging_model.dart';
import 'package:zcart/data/models/address/states_model.dart';
import 'package:zcart/data/models/product/product_variant_details_model.dart' hide Attribute;
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_utils.dart';
import 'package:zcart/data/repository/product/product_repository.dart';
import 'package:zcart/helper/get_recently_viewed.dart';
import 'package:zcart/helper/set_recently_viewed.dart';
import 'package:zcart/riverpod/notifier/product/product_state_notifier.dart';
import 'package:zcart/riverpod/state/product/product_state.dart';
import 'package:zcart/data/models/product/product_details_model.dart';

final productRepositoryProvider = Provider<IProductRepository>((ref) => ProductRepository());

final productListNotifierProvider =
    StateNotifierProvider<ProductListNotifier, ProductListState>((ref) => ProductListNotifier(ref.watch(productRepositoryProvider)));

///Product Details Providers

final productDetailsFutureProvider = FutureProvider.autoDispose.family<ProductDetailsModel?, String>((ref, slug) async {
  await ref.read(productListNotifierProvider.notifier).getProductList(slug);
  final state = ref.read(productListNotifierProvider);
  if (state is! ProductListLoadedState) {
    throw Exception('Product list not loaded');
  }
  final productList = state.productList;
  /*final product = await GetProductDetailsModel.getProductDetails(slug);
  if (product?.data?.id != null) {
    await setRecentlyViewedItems(product!.data!.id!);
    debugPrint("Saving product to recently viewed");
    getRecentlyViewedItems(ref: ref);
  }*/
  final result = productList.firstWhere((element) => element.slug == slug);
  final product = ProductDetailsModel(
    variants: Variants(images: [
      ProductImage(path: result.image),
      ProductImage(path: result.image),
      ProductImage(path: result.image),
    ], attributes: {
      /*'1': AttributeValue(name: 'ABC', value: {'1': '1', '11': '11', '12': '12'}),
      '2': AttributeValue(name: 'DEF', value: {'2': '2', '21': '21', '22': '22'}),
      '3': AttributeValue(name: 'GHI', value: {'3': '3', '31': '31', '32': '32'})
      */
    }),
    data: Data(
        id: result.id,
        currencySymbol: '\u20a6',
        title: result.title,
        rawPrice: result.price!.replaceAll(',', '').replaceAll('\u20a6', ''),
        price: result.price,
        slug: result.slug,
        hasOffer: result.hasOffer,
        offerPrice: result.offerPrice,
        stockQuantity: 50,
        //sku: 'N/A',
        // condition: 'N/A',
        minOrderQuantity: 1,
        //shippingWeight: 'N/A',
        description:
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
        //keyFeatures: ['abc', 'def', 'ghi'],
        attributes: [
          /* Attribute(id: 1, value: 1),
          Attribute(id: 2, value: 2),
          Attribute(id: 3, value: 3),
          */
        ],
        linkedItems: [
          LinkedItem(
              id: 1,
              title: result.title,
              price: result.price,
              image: result.image,
              slug: result.slug,
              hasOffer: result.hasOffer,
              offerPrice: result.offerPrice),
          LinkedItem(
              id: 1,
              title: result.title,
              price: result.price,
              image: result.image,
              slug: result.slug,
              hasOffer: result.hasOffer,
              offerPrice: result.offerPrice),
          LinkedItem(
              id: 1,
              title: result.title,
              price: result.price,
              image: result.image,
              slug: result.slug,
              hasOffer: result.hasOffer,
              offerPrice: result.offerPrice),
        ],
        feedbacks: [
          ProductDetailsFeedBack(
              id: 1,
              rating: 10,
              comment: 'Great service',
              approved: true,
              spam: true,
              updatedAt: '2025-2-23',
              customer: Customer(id: 1, name: 'John Doe', avatar: 'assets/images/male.png')),
          ProductDetailsFeedBack(
              id: 1,
              rating: 10,
              comment: 'Nice product',
              approved: true,
              spam: true,
              updatedAt: '2025-2-25',
              customer: Customer(id: 1, name: 'John Doe', avatar: 'assets/images/male.png')),
          ProductDetailsFeedBack(
              id: 1,
              rating: 10,
              comment: 'Best for me',
              approved: true,
              spam: true,
              updatedAt: '2025-2-28',
              customer: Customer(id: 1, name: 'John Doe', avatar: 'assets/images/male.png'))
        ],
        product: Product(
          image: result.image,
          // brand: 'N/A',
          //modelNumber: 'N/A',
          // gtinType: 'N/A',
          // gtin: 'N/A',
          // mpn: 'N/A',
          manufacturer: Manufacturer(slug: 'abc'),
          //origin: 'N/A',
          //availableFrom: 'N/A',
          description:
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
          //listingCount: 10,
        ),
        shop: Shop(
          id: 1,
          name: 'ABC Shop',
          slug: 'abc',
          verified: true,
          verifiedText: 'Verified',
          rating: '5.0',
          image: 'assets/images/brands/brand1.jpg',
        )),
  );
  //  print("Saving product to recently viewed");
  return product;
});

final shopPackagingFutureProvider = FutureProvider.family<List<PackagingModel>?, String>((ref, shopSlug) async {
  @override
  dynamic responseBody;
  List<PackagingModel> packagingModelList;
  try {
    responseBody = await handleResponse(await getRequest(API.packaging(shopSlug)));

    packagingModelList = (responseBody as List<dynamic>).map((e) => PackagingModel.fromJson(e)).toList();
  } catch (e) {
    return null;
  }

  if (responseBody.runtimeType == int) {
    if ((responseBody as int) > 206) {
      return null;
    }
  }
  return packagingModelList;
});

final cartShippingOptionsFutureProvider = FutureProvider.family<List<ShippingOption>?, String>((ref, url) async {
  return await GetProductDetailsModel.getCartShippingOptions(url);
});

final getProductDetailsModelProvider = Provider<GetProductDetailsModel>((ref) {
  return GetProductDetailsModel();
});

class GetProductDetailsModel {
  static Future<ProductDetailsModel?> getProductDetails(String slug) async {
    final responseBody = await handleResponse(await getRequest(API.productDetails(slug)));

    if (responseBody.runtimeType == int && responseBody > 206) {
      return null;
    }

    ProductDetailsModel productModel = ProductDetailsModel.fromJson(responseBody);

    return productModel;
  }

  Future<ProductVariantDetailsModel?> getProductVariantDetails(String slug, Map<dynamic, dynamic> requestBody) async {
    final responseBody = await handleResponse(await postRequest(API.productVariantDetails(slug), requestBody));

    if (responseBody.runtimeType == int && responseBody > 206) {
      return null;
    }
    ProductVariantDetailsModel productVariantDetailsModel = ProductVariantDetailsModel.fromJson(responseBody);
    return productVariantDetailsModel;
  }

  Future<List<ShippingOption>?> getProductShippingOptions({
    required int countryId,
    required int listingId,
    int? stateId,
  }) async {
    dynamic responseBody;
    var requestBody = {'country_id': countryId.toString(), 'state_id': stateId.toString()};
    List<ShippingOption> shippingOptions;
    try {
      responseBody = await handleResponse(await postRequest(API.shippingOptions(listingId), requestBody));
      shippingOptions = List<ShippingOption>.from(responseBody["shipping_options"].map((x) => ShippingOption.fromJson(x)));
    } catch (e) {
      return null;
    }
    if (responseBody.runtimeType == int) {
      if (responseBody > 206) {
        return null;
      }
    }

    return shippingOptions;
  }

  Future<List<States>?> getStatesFromSelectedCountry(int countryID) async {
    dynamic responseBody;
    StatesModel statesModel;
    try {
      responseBody = await handleResponse(await getRequest(API.states(countryID), bearerToken: true));
      statesModel = StatesModel.fromJson(responseBody);
    } catch (e) {
      return null;
    }
    if (responseBody.runtimeType == int && responseBody > 206) {
      return null;
    }
    return statesModel.data;
  }

  static Future<List<ShippingOption>?> getCartShippingOptions(url) async {
    dynamic responseBody;

    List<ShippingOption> shippingOptions;
    try {
      responseBody = await handleResponse(await getRequest(url));
      shippingOptions = List<ShippingOption>.from(responseBody["data"].map((x) => ShippingOption.fromJson(x)));
    } catch (e) {
      return null;
    }
    if (responseBody.runtimeType == int) {
      if (responseBody > 206) {
        return null;
      }
    }

    return shippingOptions;
  }
}

String cartUrl(int cartId, int? countryId, int? stateId) {
  var params = {
    'ship_to_acountry_id': countryId.toString(),
    'ship_to_state_id': stateId.toString(),
  };

  String url = API.shippingOptionsForCart(cartId) + "?" + params.entries.map((e) => "${e.key}=${e.value}").join("&");

  return url;
}
