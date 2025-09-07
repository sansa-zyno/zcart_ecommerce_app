import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_category_repository.dart';
import 'package:zcart/data/models/categories/category_subgroup_model.dart';
import 'package:zcart/data/models/categories/subgroup_category_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/category_item_state.dart';
import 'package:zcart/riverpod/state/category_state.dart';
import 'package:zcart/data/models/categories/category_model.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

class CategoryNotifier extends StateNotifier<CategoryState> {
  final ICategoryRepository _iCategoryRepository;

  CategoryNotifier(this._iCategoryRepository) : super(const CategoryInitialState());

  Future<void> getCategory() async {
    List<CategoryList> category = [
      CategoryList(
        id: 1,
        name: "Laptops",
        slug: "laptop",
        description: "",
        coverImage: "assets/images/products/laptop1.jpg",
        iconImage: "assets/images/products/laptop1.jpg",
      ),
      CategoryList(
        id: 2,
        name: "Phones",
        slug: "phone",
        description: "",
        coverImage: "assets/images/products/phone1.jpg",
        iconImage: "assets/images/products/phone1.jpg",
      ),
      CategoryList(
        id: 3,
        name: "Cloths",
        slug: "cloth",
        description: "",
        coverImage: "assets/images/products/cloth1.jpg",
        iconImage: "assets/images/products/cloth1.jpg",
      ),
      CategoryList(
        id: 4,
        name: "Shoes",
        slug: "shoe",
        description: "",
        coverImage: "assets/images/products/shoe1.jpg",
        iconImage: "assets/images/products/shoe1.jpg",
      ),
      CategoryList(
        id: 5,
        name: "Wrist-Watches",
        slug: "wristwatch",
        description: "",
        coverImage: "assets/images/products/wristwatch1.jpg",
        iconImage: "assets/images/products/wristwatch1.jpg",
      ),
    ];
    try {
      state = const CategoryLoadingState();
      //final category = await (_iCategoryRepository.fetchCategory());

      category.insert(0, CategoryList.fromJson({"name": LocaleKeys.all_categories.tr()})); //to show all categories tab
      state = CategoryLoadedState(category);
    } on NetworkException {
      state = CategoryErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}

class CategorySubgroupNotifier extends StateNotifier<CategorySubgroupState> {
  final ICategoryRepository _iCategoryRepository;

  CategorySubgroupNotifier(this._iCategoryRepository) : super(const CategorySubgroupInitialState());

  int? _selectedSubgroup;

  get getSelectedSubgroup => _selectedSubgroup;

  set setSelectedSubgroup(value) {
    _selectedSubgroup = value;
  }

  resetState() {
    state = const CategorySubgroupInitialState();
    _selectedSubgroup = null;
  }

  Future<void> getCategorySubgroup(String categoryID) async {
    resetState();
    List<CategorySubgroup> categorySubgroupList = [];
    if (categoryID == '1') {
      //Laptops
      categorySubgroupList = [
        CategorySubgroup(id: 11, name: "New", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
        CategorySubgroup(id: 12, name: "UK Used", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
        CategorySubgroup(id: 13, name: "Chinese Made", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
        CategorySubgroup(id: 14, name: "Belgium Used", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop'),
        CategorySubgroup(id: 15, name: "Others", coverImage: 'assets/images/products/laptop1.jpg', slug: 'laptop')
      ];
    } else if (categoryID == '2') {
      //Phones
      categorySubgroupList = [
        CategorySubgroup(id: 21, name: "New", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
        CategorySubgroup(id: 22, name: "UK Used", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
        CategorySubgroup(id: 23, name: "Chinese Made", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
        CategorySubgroup(id: 24, name: "Belgium Used", coverImage: "assets/images/products/phone1.jpg", slug: 'phone'),
        CategorySubgroup(id: 25, name: "Others", coverImage: "assets/images/products/phone1.jpg", slug: 'phone')
      ];
    } else if (categoryID == '3') {
      //Cloths
      categorySubgroupList = [
        CategorySubgroup(id: 31, name: "New", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
        CategorySubgroup(id: 32, name: "UK Used", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
        CategorySubgroup(id: 33, name: "Chinese Made", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
        CategorySubgroup(id: 34, name: "Belgium Used", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
        CategorySubgroup(id: 35, name: "Others", coverImage: "assets/images/products/cloth1.jpg", slug: 'cloth')
      ];
    } else if (categoryID == '4') {
      //Shoes
      categorySubgroupList = [
        CategorySubgroup(id: 41, name: "New", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
        CategorySubgroup(id: 42, name: "UK Used", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
        CategorySubgroup(id: 43, name: "Chinese Made", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
        CategorySubgroup(id: 44, name: "Belgium Used", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
        CategorySubgroup(id: 45, name: "Others", coverImage: "assets/images/products/shoe1.jpg", slug: 'shoe')
      ];
    } else {
      //Wristwatches
      categorySubgroupList = [
        CategorySubgroup(id: 51, name: "New", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
        CategorySubgroup(id: 52, name: "UK Used", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
        CategorySubgroup(id: 53, name: "Chinese Made", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
        CategorySubgroup(id: 54, name: "Belgium Used", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
        CategorySubgroup(id: 55, name: "Others", coverImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch')
      ];
    }
    try {
      state = const CategorySubgroupLoadingState();
      //final categorySubgroupList =await _iCategoryRepository.fetchCategorySubgroupList(categoryID);
      state = CategorySubgroupLoadedState(categorySubgroupList);
    } on NetworkException {
      state = CategorySubgroupErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}

class SubgroupCategoryNotifier extends StateNotifier<SubgroupCategoryState> {
  final ICategoryRepository _iCategoryRepository;

  SubgroupCategoryNotifier(this._iCategoryRepository) : super(const SubgroupCategoryInitialState());

  int? _selectedSubgroupCategory;

  get getSelectedSubgroupCategory => _selectedSubgroupCategory;

  set setSelectedSubgroupCategory(value) {
    _selectedSubgroupCategory = value;
  }

  resetState() {
    state = const SubgroupCategoryInitialState();
    _selectedSubgroupCategory = null;
  }

  Future<void> getSubgroupCategory(String subgroupID) async {
    resetState();
    try {
      state = const SubgroupCategoryLoadingState();
      //final subgroupCategoryList = await _iCategoryRepository.fetchSubgroupCategoryList(subgroupID);
      List<SubgroupCategory> subgroupCategoryList = [];
      if (subgroupID.startsWith('1')) {
        subgroupCategoryList = [
          SubgroupCategory(id: 111, name: "HP", featureImage: "assets/images/products/laptop1.jpg", slug: 'laptop'),
          SubgroupCategory(id: 112, name: "Lenovo", featureImage: "assets/images/products/laptop2.jpg", slug: 'laptop'),
          SubgroupCategory(id: 113, name: "Dell", featureImage: "assets/images/products/laptop3.jpg", slug: 'laptop'),
          SubgroupCategory(id: 114, name: "Acer", featureImage: "assets/images/products/laptop4.jpg", slug: 'laptop'),
          SubgroupCategory(id: 115, name: "MacBook", featureImage: "assets/images/products/laptop5.jpg", slug: 'laptop')
        ];
      } else if (subgroupID.startsWith('2')) {
        subgroupCategoryList = [
          SubgroupCategory(id: 211, name: "iphone", featureImage: "assets/images/products/phone1.jpg", slug: 'phone'),
          SubgroupCategory(id: 212, name: "Samsung", featureImage: "assets/images/products/phone2.jpg", slug: 'phone'),
          SubgroupCategory(id: 213, name: "Huawei", featureImage: "assets/images/products/phone3.jpg", slug: 'phone'),
          SubgroupCategory(id: 214, name: "Redmi", featureImage: "assets/images/products/phone4.jpg", slug: 'phone'),
          SubgroupCategory(id: 215, name: "Nokia", featureImage: "assets/images/products/phone5.jpg", slug: 'phone')
        ];
      } else if (subgroupID.startsWith('3')) {
        subgroupCategoryList = [
          SubgroupCategory(id: 311, name: "T-shirt", featureImage: "assets/images/products/cloth1.jpg", slug: 'cloth'),
          SubgroupCategory(id: 312, name: "Polo", featureImage: "assets/images/products/cloth2.jpg", slug: 'cloth'),
          SubgroupCategory(id: 313, name: "Suit", featureImage: "assets/images/products/cloth3.jpg", slug: 'cloth'),
          SubgroupCategory(id: 314, name: "Coat", featureImage: "assets/images/products/cloth4.jpg", slug: 'cloth'),
          SubgroupCategory(id: 315, name: "Agbada", featureImage: "assets/images/products/cloth5.jpg", slug: 'cloth')
        ];
      } else if (subgroupID.startsWith('4')) {
        subgroupCategoryList = [
          SubgroupCategory(id: 411, name: "Nike", featureImage: "assets/images/products/shoe1.jpg", slug: 'shoe'),
          SubgroupCategory(id: 412, name: "Trainers", featureImage: "assets/images/products/shoe2.jpg", slug: 'shoe'),
          SubgroupCategory(id: 413, name: "Timberland", featureImage: "assets/images/products/shoe3.jpg", slug: 'shoe'),
          SubgroupCategory(id: 414, name: "Tennis", featureImage: "assets/images/products/shoe4.jpg", slug: 'shoe'),
          SubgroupCategory(id: 415, name: "Others", featureImage: "assets/images/products/shoe5.jpg", slug: 'shoe')
        ];
      } else {
        subgroupCategoryList = [
          SubgroupCategory(id: 511, name: "Rubber", featureImage: "assets/images/products/wristwatch1.jpg", slug: 'wristwatch'),
          SubgroupCategory(id: 512, name: "Leather", featureImage: "assets/images/products/wristwatch2.jpg", slug: 'wristwatch'),
          SubgroupCategory(id: 513, name: "Silver", featureImage: "assets/images/products/wristwatch3.jpg", slug: 'wristwatch'),
          SubgroupCategory(id: 514, name: "Gold", featureImage: "assets/images/products/wristwatch4.jpg", slug: 'wristwatch'),
          SubgroupCategory(id: 515, name: "Diamond", featureImage: "assets/images/products/wristwatch5.jpg", slug: 'wristwatch')
        ];
      }
      state = SubgroupCategoryLoadedState(subgroupCategoryList);
    } on NetworkException {
      state = SubgroupCategoryErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}

class CategoryItemNotifier extends StateNotifier<CategoryItemState> {
  final ICategoryItemRepository _iCategoryItemRepository;

  CategoryItemNotifier(this._iCategoryItemRepository) : super(const CategoryItemInitialState());

  Future<void> getCategoryItem(String? slug) async {
    try {
      state = const CategoryItemLoadingState();
      final categoryItemList = await _iCategoryItemRepository.fetchCategoryItemList(slug);
      state = CategoryItemLoadedState(categoryItemList);
    } on NetworkException {
      state = CategoryItemErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
