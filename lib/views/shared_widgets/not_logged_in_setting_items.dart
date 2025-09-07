import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:zcart/views/screens/tabs/account_tab/blogs/blogs_screen.dart';
import 'package:zcart/views/screens/tabs/account_tab/settings/settings_page.dart';

class NotLoggedInSettingItems extends StatelessWidget {
  const NotLoggedInSettingItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /* Card(
          elevation: 0,
          child: ListTile(
            title: Text(LocaleKeys.language.tr(),
                style: Theme.of(context).textTheme.subtitle2!),
            leading: const Icon(Icons.translate),
            onTap: () {
              updateLanguage(context);
            },
          ),
        ),*/
        /*if (MyConfig.isDynamicThemeActive)
          Card(
            elevation: 0,
            child: ListTile(
              title: Text("Dark Mode",
                  style: Theme.of(context).textTheme.subtitle2!),
              trailing: EasyDynamicThemeSwitch(),
              leading: const Icon(Icons.color_lens),
            ),
          ),*/
        /*if (Platform.isAndroid)
          Card(
            elevation: 0,
            child: ListTile(
              title: Text(LocaleKeys.clear_cache.tr(),
                  style: Theme.of(context).textTheme.subtitle2!),
              leading: const Icon(Icons.delete_forever),
              onTap: () async {
                await clearCache(context);
              },
            ),
          ),*/
        Card(
          elevation: 0,
          child: ListTile(
            /*title: Text(LocaleKeys.blogs.tr(),
                style: Theme.of(context).textTheme.subtitle2!),*/
            title: Text("News", style: Theme.of(context).textTheme.subtitle2!),
            leading: const Icon(CupertinoIcons.doc_append),
            onTap: () {
              context.nextPage(const BlogsScreen());
            },
          ),
        ),
        const CompanyInfoWidgets(),
      ],
    );
  }
}
