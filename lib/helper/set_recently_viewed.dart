import 'package:hive/hive.dart';
import 'package:zcart/helper/constants.dart';

Future<void> setRecentlyViewedItems(int id) async {
  var box = Hive.box(hiveBox);

  List<String>? recentlyViewedIds = await box.get(recentlyReviewedIds);
  if (recentlyViewedIds == null) {
    await box.put(recentlyReviewedIds, [id.toString()]);
  } else {
    recentlyViewedIds.add(id.toString());
    await box.put(recentlyReviewedIds, recentlyViewedIds.toSet().toList());
  }
}
