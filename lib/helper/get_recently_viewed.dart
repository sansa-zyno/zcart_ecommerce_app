import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import 'package:zcart/helper/constants.dart';
import 'package:zcart/riverpod/providers/recently_viewed_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void getRecentlyViewedItems(
    {BuildContext? context, ProviderReference? ref}) async {
  var box = Hive.box(hiveBox);
  List<String>? recentlyViewed = box.get(recentlyReviewedIds);

  debugPrint("Recently Reviewd :  $recentlyViewed");

  try {
    if (recentlyViewed == null) {
      if (context == null) {
        await ref!
            .read(recentlyViewedNotifierProvider.notifier)
            .getRecentlyViwedItems([]);
      } else {
        await context
            .read(recentlyViewedNotifierProvider.notifier)
            .getRecentlyViwedItems([]);
      }
    } else {
      if (context == null) {
        await ref!
            .read(recentlyViewedNotifierProvider.notifier)
            .getRecentlyViwedItems(recentlyViewed);
      } else {
        await context
            .read(recentlyViewedNotifierProvider.notifier)
            .getRecentlyViwedItems(recentlyViewed);
      }
    }
  } catch (e) {
    debugPrint("Ancestor warning : $e");
  }
}
