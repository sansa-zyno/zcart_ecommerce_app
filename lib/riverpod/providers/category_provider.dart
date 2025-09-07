import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_category_repository.dart';
import 'package:zcart/data/models/categories/featured_categories_model.dart';
import 'package:zcart/data/models/categories/category_subgroup_model.dart';
import 'package:zcart/data/models/categories/subgroup_category_model.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/data/network/network_utils.dart';
import 'package:zcart/riverpod/notifier/category_state_notifier.dart';
import 'package:zcart/data/repository/category_repository.dart';
import 'package:zcart/riverpod/state/category_item_state.dart';
import 'package:zcart/riverpod/state/category_state.dart';

final categoryRepositoryProvider = Provider<ICategoryRepository>((ref) => CategoryRepository());

final categoryNotifierProvider =
    StateNotifierProvider<CategoryNotifier, CategoryState>((ref) => CategoryNotifier(ref.watch(categoryRepositoryProvider)));

final categorySubgroupNotifierProvider =
    StateNotifierProvider<CategorySubgroupNotifier, CategorySubgroupState>((ref) => CategorySubgroupNotifier(ref.watch(categoryRepositoryProvider)));

final subgroupCategoryNotifierProvider =
    StateNotifierProvider<SubgroupCategoryNotifier, SubgroupCategoryState>((ref) => SubgroupCategoryNotifier(ref.watch(categoryRepositoryProvider)));

final categoryItemRepositoryProvider = Provider<ICategoryItemRepository>((ref) => CategoryItemRepository());

final categoryItemNotifierProvider =
    StateNotifierProvider<CategoryItemNotifier, CategoryItemState>((ref) => CategoryItemNotifier(ref.watch(categoryItemRepositoryProvider)));

//futures

/*final featuredCategoriesProvider =
    FutureProvider<FeaturedCategoriesModel?>((ref) async {
  final responseBody =
      await handleResponse(await getRequest(API.featuredCategories));
  if (responseBody.runtimeType == int && responseBody > 206) {
    return null;
  }
  FeaturedCategoriesModel categoriesModel =
      FeaturedCategoriesModel.fromMap(responseBody);

  return categoriesModel;
});&*/

final categorySubgroupsProvider = FutureProvider.family<CategorySubGroupModel?, int>((ref, groupId) async {
  /*final responseBody = await handleResponse(await getRequest(API.categorySubgroupOfGroups(gorupId.toString())));
  if (responseBody.runtimeType == int && responseBody > 206) {
    return null;
  }
  CategorySubGroupModel categorySubGroupModel =
      CategorySubGroupModel.fromJson(responseBody);*/

  CategorySubGroupModel categorySubGroupModel = CategorySubGroupModel(data: []);
  if (groupId == 1) {
    //Laptops
    categorySubGroupModel = CategorySubGroupModel(data: [
      CategorySubgroup(id: 11, name: "New", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
      CategorySubgroup(id: 12, name: "UK Used", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
      CategorySubgroup(id: 13, name: "Chinese Made", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
      CategorySubgroup(id: 14, name: "Belgium Used", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
      CategorySubgroup(id: 15, name: "Others", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop')
    ]);
  } else if (groupId == 2) {
    //Phones
    categorySubGroupModel = CategorySubGroupModel(data: [
      CategorySubgroup(id: 21, name: "New", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
      CategorySubgroup(id: 22, name: "UK Used", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
      CategorySubgroup(id: 23, name: "Chinese Made", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
      CategorySubgroup(id: 24, name: "Belgium Used", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
      CategorySubgroup(id: 25, name: "Others", coverImage: "assets/images/products/phone1.jpg", slug: 'phone')
    ]);
  } else if (groupId == 3) {
    //Cloths
    categorySubGroupModel = CategorySubGroupModel(data: [
      CategorySubgroup(id: 31, name: "New", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
      CategorySubgroup(id: 32, name: "UK Used", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
      CategorySubgroup(id: 33, name: "Chinese Made", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
      CategorySubgroup(id: 34, name: "Belgium Used", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
      CategorySubgroup(id: 35, name: "Others", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth')
    ]);
  } else if (groupId == 4) {
    //Shoes
    categorySubGroupModel = CategorySubGroupModel(data: [
      CategorySubgroup(id: 41, name: "New", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
      CategorySubgroup(id: 42, name: "UK Used", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
      CategorySubgroup(id: 43, name: "Chinese Made", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
      CategorySubgroup(id: 44, name: "Belgium Used", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
      CategorySubgroup(id: 45, name: "Others", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe')
    ]);
  } else {
    //Wristwathes
    categorySubGroupModel = CategorySubGroupModel(data: [
      CategorySubgroup(id: 51, name: "New", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
      CategorySubgroup(id: 52, name: "UK Used", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
      CategorySubgroup(id: 53, name: "Chinese Made", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
      CategorySubgroup(id: 54, name: "Belgium Used", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
      CategorySubgroup(id: 55, name: "Others", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch')
    ]);
  }

  return categorySubGroupModel;
});

final categoriesOfSubgroupProvider = FutureProvider.family<SubgroupCategoryModel?, int>((ref, subGroupId) async {
  /*final responseBody = await handleResponse(
      await getRequest(API.categoriesOfSubGroups(subGroupId.toString())));
  if (responseBody.runtimeType == int && responseBody > 206) {
    return null;
  }
  SubgroupCategoryModel subgroupCategoryModel =
      SubgroupCategoryModel.fromJson(responseBody);*/
  SubgroupCategoryModel subgroupCategoryModel = SubgroupCategoryModel(data: []);

  if (subGroupId.toString().startsWith('1')) {
    subgroupCategoryModel = SubgroupCategoryModel(data: [
      SubgroupCategory(id: 111, name: "HP", featureImage: "assets/images/products/laptop1.jpg", slug: 'laptop'),
      SubgroupCategory(id: 112, name: "Lenovo", featureImage: "assets/images/products/laptop2.jpg", slug: 'laptop'),
      SubgroupCategory(id: 113, name: "Dell", featureImage: "assets/images/products/laptop3.jpg", slug: 'laptop'),
      SubgroupCategory(id: 114, name: "Acer", featureImage: "assets/images/products/laptop4.jpg", slug: 'laptop'),
      SubgroupCategory(id: 115, name: "MacBook", featureImage: "assets/images/products/laptop5.jpg", slug: 'laptop')
    ]);
  } else if (subGroupId.toString().startsWith('2')) {
    subgroupCategoryModel = SubgroupCategoryModel(data: [
      SubgroupCategory(id: 211, name: "iphone", featureImage: "assets/images/products/phone1.jpg", slug: 'phone'),
      SubgroupCategory(id: 212, name: "Samsung", featureImage: "assets/images/products/phone2.jpg", slug: 'phone'),
      SubgroupCategory(id: 213, name: "Huawei", featureImage: "assets/images/products/phone3.jpg", slug: 'phone'),
      SubgroupCategory(id: 214, name: "Redmi", featureImage: "assets/images/products/phone4.jpg", slug: 'phone'),
      SubgroupCategory(id: 215, name: "Nokia", featureImage: "assets/images/products/phone5.jpg", slug: 'phone')
    ]);
  } else if (subGroupId.toString().startsWith('3')) {
    subgroupCategoryModel = SubgroupCategoryModel(data: [
      SubgroupCategory(id: 311, name: "T-shirt", featureImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
      SubgroupCategory(id: 312, name: "Polo", featureImage: "assets/images/products/cloth2.jpg", slug: 'cloth'),
      SubgroupCategory(id: 313, name: "Suit", featureImage: "assets/images/products/cloth3.jpg", slug: 'cloth'),
      SubgroupCategory(id: 314, name: "Coat", featureImage: "assets/images/products/cloth4.jpg", slug: 'cloth'),
      SubgroupCategory(id: 315, name: "Agbada", featureImage: "assets/images/products/cloth5.jpg", slug: 'cloth')
    ]);
  } else if (subGroupId.toString().startsWith('4')) {
    subgroupCategoryModel = SubgroupCategoryModel(data: [
      SubgroupCategory(id: 411, name: "Nike", featureImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
      SubgroupCategory(id: 412, name: "Trainers", featureImage: "assets/images/products/shoe2.jpg", slug: 'shoe'),
      SubgroupCategory(id: 413, name: "Timberland", featureImage: "assets/images/products/shoe3.jpg", slug: 'shoe'),
      SubgroupCategory(id: 414, name: "Tennis", featureImage: "assets/images/products/shoe4.jpg", slug: 'shoe'),
      SubgroupCategory(id: 415, name: "Others", featureImage: "assets/images/products/shoe5.jpg", slug: 'shoe')
    ]);
  } else {
    subgroupCategoryModel = SubgroupCategoryModel(data: [
      SubgroupCategory(id: 511, name: "Rubber", featureImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
      SubgroupCategory(id: 512, name: "Leather", featureImage: "assets/images/products/wristwatch2.jpg", slug: 'wristwatch'),
      SubgroupCategory(id: 513, name: "Silver", featureImage: "assets/images/products/wristwatch3.jpg", slug: 'wristwatch'),
      SubgroupCategory(id: 514, name: "Gold", featureImage: "assets/images/products/wristwatch4.jpg", slug: 'wristwatch'),
      SubgroupCategory(id: 515, name: "Diamond", featureImage: "assets/images/products/wristwatch5.jpg", slug: 'wristwatch')
    ]);
  }

  return subgroupCategoryModel;
});
