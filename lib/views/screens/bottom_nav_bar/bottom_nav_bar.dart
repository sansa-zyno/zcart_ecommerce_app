import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:zcart/Theme/styles/colors.dart';
import 'package:zcart/data/network/network_utils.dart';
import 'package:zcart/helper/constants.dart';
import 'package:zcart/riverpod/providers/cart_provider.dart';
import 'package:zcart/riverpod/state/cart_state.dart';
import 'tab_navigation_item.dart';

class BottomNavBar extends StatefulWidget {
  final String selectedTabId;

  const BottomNavBar({
    Key? key,
    this.selectedTabId = homeTabId,
  }) : super(key: key);

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late String _selectedTabId;

  @override
  void initState() {
    super.initState();

    getLoginState();

    _selectedTabId = widget.selectedTabId;

    //final systemConfigFutureRef = context.read(systemConfigFutureProvider);

    //final packageInfoRef = context.read(packageInfoProvider);

    /* Future.delayed(const Duration(seconds: 5), () {
      systemConfigFutureRef.whenData(
        (value) {
          log('System Config: $value');

          packageInfoRef.whenData((package) {
            log('Package Info: $package');

            final compatible = (value?.data?.compatibleAppVersion ?? '')
                .split('.')
                .take(2)
                .join('.');

            final appVersion = package.version.split('.').take(2).join('.');

            log('Compatible Version: $compatible');
            log('App Version Version: $appVersion');

            if (compatible != appVersion) {
              showCustomConfirmDialog(
                context,
                dialogType: DialogType.RETRY,
                primaryColor: kPriceColor,
                positiveText: "Contact",
                title: "WARNING!",
                subTitle:
                    "The API is not fully compatible, please ask site admin to upgrade the API",
                onAccept: () {
                  launchURL("${MyConfig.appUrl}/page/contact-us/");
                },
              );
            }
          });
        },
      );
    });*/
  }

  getLoginState() async {
    accessAllowed = getBoolAsync(loggedIn, defaultValue: false);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, watch, _) {
      final cartState = watch(cartNotifierProvider);
      //final wishlistPluginCheck = watch(checkWishlistPluginProvider);
      int cartItems = 0;
      if (cartState is CartLoadedState) {
        for (var item in cartState.cartList!) {
          cartItems += item.items!.length;
        }
      }

      return WillPopScope(
        onWillPop: () async {
          if (_selectedTabId == homeTabId) {
            return true;
          } else {
            setState(() {
              _selectedTabId = homeTabId;
            });
            return false;
          }
        },
        child: Builder(
          builder: (data) {
            final List<TabNavigationItem> navItems = [];
            if (accessAllowed) {
              navItems.addAll(TabNavigationItem.items);
            } else {
              final tempItems = TabNavigationItem.items;
              tempItems.removeAt(3);
              navItems.addAll(tempItems);
            }

            return SafeArea(
              child: Scaffold(
                body: PageTransitionSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, primaryAnimation, secondaryAnimation) => FadeThroughTransition(
                    fillColor: Colors.transparent,
                    animation: primaryAnimation,
                    secondaryAnimation: secondaryAnimation,
                    child: child,
                  ),
                  child: navItems.firstWhere((element) => element.id == _selectedTabId).page,
                ),
                bottomNavigationBar: Stack(
                  children: [
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: BottomNavigationBar(
                        currentIndex: navItems.indexWhere((item) {
                          return item.id == _selectedTabId;
                        }),
                        onTap: (int index) {
                          setState(() {
                            _selectedTabId = navItems[index].id;
                          });
                        },
                        backgroundColor: kPrimaryColor,
                        type: BottomNavigationBarType.fixed,
                        unselectedItemColor: kBottomBarUnselectedColor,
                        selectedItemColor: kLightColor,
                        selectedFontSize: 11,
                        elevation: 0,
                        showUnselectedLabels: false,
                        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
                        items: [
                          for (final item in navItems)
                            BottomNavigationBarItem(
                              icon: item.icon,
                              label: item.label,
                              activeIcon: item.selectedIcon,
                            )
                        ],
                      ),
                    ),
                    navItems.elementAt(3).id != cartTabId
                        ? const SizedBox()
                        : Positioned(
                            top: 5,
                            right: (context.width() / navItems.length) + (10 + navItems.length / 2),
                            child: CircleAvatar(
                              backgroundColor: kLightColor,
                              radius: 10,
                              child: Text(
                                cartItems.toString(),
                                style: context.theme.textTheme.caption!.copyWith(color: kPrimaryDarkTextColor, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            );
          },
          /* loading: () => const Scaffold(
                    body: Center(
                  child: LoadingWidget(),
                )),*/
          //error: (_, __) => const Scaffold(body: ProductLoadingWidget())
        ),
      );
    });
  }
}
