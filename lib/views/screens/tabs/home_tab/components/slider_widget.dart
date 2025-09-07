import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:zcart/data/models/sliders/slider_model.dart';
import 'package:zcart/data/network/api.dart';
import 'package:zcart/riverpod/providers/brand_provider.dart';
import 'package:zcart/riverpod/providers/provider.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:zcart/views/screens/brand/brand_profile.dart';
import 'package:zcart/views/screens/product_details/product_details_screen.dart';
import 'package:zcart/views/screens/product_list/product_list_screen.dart';
import 'package:zcart/views/screens/tabs/vendors_tab/vendors_details.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget(this.sliderList, {Key? key}) : super(key: key);

  final List<SliderList>? sliderList;

  @override
  Widget build(BuildContext context) {
    for (SliderList item in sliderList!) {
      log(item.image!.path);
    }
    return CarouselSlider(
        options: CarouselOptions(
          scrollDirection: Axis.horizontal,
          height: context.percentHeight * 25,
          viewportFraction: 1,
          autoPlay: true,
        ),
        items: sliderList!
            .map((item) => SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    /*imageUrl:*/ item.image!.path!,
                    fit: BoxFit.cover,
                    //errorWidget: (context, url, error) => const SizedBox(),
                    /*progressIndicatorBuilder: (context, url, progress) =>
                        Center(
                      child:
                          CircularProgressIndicator(value: progress.progress),
                    ),*/
                  ),
                ).cornerRadius(10).onInkTap(() async {
                  if (item.link != null && item.link!.isNotEmpty) {
                    debugPrint(item.link);
                    var splittedLink = item.link;
                    if (item.link!.contains(API.base.split("/")[2])) {
                      //split and match [*.incevio.cloud]
                      splittedLink = item.link.splitAfter(
                          '.${API.base.split(".").last.split("/").first}');
                    } else {
                      splittedLink = item.link;
                    }
                    String type = splittedLink!.split('/')[1];
                    if (type == 'categories') {
                      toast(
                        LocaleKeys.no_offer.tr(),
                      );
                    } else if (type == 'category') {
                      context
                          .read(categoryItemNotifierProvider.notifier)
                          .getCategoryItem(splittedLink);
                      context.nextPage(ProductListScreen(title: item.title));
                    } else if (type == 'shop') {
                      var modifiedSplittedLink =
                          splittedLink.substring(6); //6 is for '/shop/'
                      context
                          .read(vendorItemsNotifierProvider.notifier)
                          .getVendorItems(modifiedSplittedLink);
                      context
                          .read(vendorDetailsNotifierProvider.notifier)
                          .getVendorDetails(modifiedSplittedLink);
                      context
                          .read(vendorItemsNotifierProvider.notifier)
                          .getVendorItems(modifiedSplittedLink);
                      context.nextPage(const VendorsDetailsScreen());
                    } else if (type == 'brand') {
                      var modifiedSplittedLink =
                          splittedLink.substring(7); //7 is for '/brand/'
                      context
                          .read(brandProfileNotifierProvider.notifier)
                          .getBrandProfile(modifiedSplittedLink);
                      context.nextPage(const BrandProfileScreen());
                      await context
                          .read(brandProfileNotifierProvider.notifier)
                          .getBrandProfile(modifiedSplittedLink);

                      await context
                          .read(brandItemsListNotifierProvider.notifier)
                          .getBrandItemsList(modifiedSplittedLink);
                    } else if (type == 'product') {
                      var modifiedSplittedLink =
                          splittedLink.substring(9); //7 is for '/product/'

                      context.nextPage(ProductDetailsScreen(
                          productSlug: modifiedSplittedLink));
                    } else {
                      toast(
                        LocaleKeys.no_offer.tr(),
                      );
                    }
                  } else {
                    toast(
                      LocaleKeys.no_offer.tr(),
                    );
                  }
                }))
            .toList());
  }
}
