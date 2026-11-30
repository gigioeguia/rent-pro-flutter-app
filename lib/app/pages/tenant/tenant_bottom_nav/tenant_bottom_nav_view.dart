import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as fm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../../../i18n/strings.g.dart';
import '../../../routes/app_routes.gr.dart';
import '../../../widgets/widgets.dart';
import '../../common/widgets/widgets.dart';

@RoutePage()
class TenantBottomNavView extends ConsumerStatefulWidget {
  const TenantBottomNavView({super.key});

  @override
  ConsumerState<TenantBottomNavView> createState() => _TenantBottomNavViewState();
}

class _TenantBottomNavViewState extends ConsumerState<TenantBottomNavView> {
  final scaffoldKey = fm.GlobalKey<fm.ScaffoldState>();
  List<PageRouteInfo<dynamic>> get rotues => [
    TenantHomeRoute(scaffoldKey: scaffoldKey),
    TenantWishlistRoute(scaffoldKey: scaffoldKey),
    TenantMyRentListRoute(scaffoldKey: scaffoldKey),
    TenantMaintenanceListRoute(scaffoldKey: scaffoldKey),
    TenantSettingsRoute(scaffoldKey: scaffoldKey),
  ];

  List<NavDrawerTileItem> get navigationRoutes {
    return [
      NavDrawerTileItem(
        // title: "Home",
        title: context.t.common.home,
        icon: Icons.home,
        bottomNavIndex: 0,
        tileType: NavDrawerTileType.bottomNav,
      ),
      NavDrawerTileItem(
        // title: "Applications",
        title: context.t.common.applications,
        icon: Icons.send,
        route: TenantApplicationListRoute(),
      ),
      NavDrawerTileItem(
        // title: "My Rent",
        title: context.t.common.myRent,
        bottomNavIndex: 2,
        tileType: NavDrawerTileType.bottomNav,
        icon: Icons.home,
      ),
      NavDrawerTileItem(
        // title: "Wishlist",
        title: context.t.common.wishlist,
        icon: Icons.favorite,
        bottomNavIndex: 1,
        tileType: NavDrawerTileType.bottomNav,
      ),
      NavDrawerTileItem(
        // title: "Maintenance",
        title: context.t.common.maintenance,
        icon: Icons.show_chart,
        bottomNavIndex: 3,
        tileType: NavDrawerTileType.bottomNav,
      ),
      NavDrawerTileItem(
        // title: "Payment",
        title: context.t.common.payment,
        tileType: NavDrawerTileType.submenu,
        icon: Icons.account_balance_wallet,
        submenu: [
          NavDrawerTileItem(
            // title: "Security Deposit",
            title: context.t.common.securityDeposit,
            route: const TenantSecurityDepositListRoute(),
          ),
          NavDrawerTileItem(
            // title: "Rent Payment",
            title: context.t.common.rentPayment,
            route: TenantRentPaymentListRoute(),
          ),
          NavDrawerTileItem(
            // title: "Refund Request",
            title: context.t.common.refundRequest,
            route: TenantRefundRequestListRoute(),
          ),
        ],
      ),
      NavDrawerTileItem(
        // title: "Log Out",
        title: context.t.common.logout,
        icon: Icons.logout,
        tileType: NavDrawerTileType.createAction('logout'),
      ),
    ];
  }

  int currentIndex = 0;
  void setCurrentIndex(int index, TabsRouter tabsRouter) {
    setState(() {
      currentIndex = index;
      tabsRouter.setActiveIndex(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final _theme = Theme.of(context);
    return BackButtonInvoker(
      child: AutoTabsScaffold(
        scaffoldKey: scaffoldKey,
        animationDuration: Duration.zero,
        backgroundColor: DAppColors.kSurfaceLight,
        routes: rotues,
        bottomNavigationBuilder: (context, tabsRouter) {
          return Theme(
            data: _theme.copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
            ),
            child: BottomNavigationBar(
              currentIndex: tabsRouter.activeIndex,
              onTap: (value) => setCurrentIndex(value, tabsRouter),
              type: BottomNavigationBarType.fixed,
              backgroundColor: _theme.colorScheme.primaryContainer,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  activeIcon: Icon(Icons.home),
                  // label: 'Home',
                  label: context.t.common.home,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  activeIcon: Icon(Icons.favorite),
                  // label: 'Wishlist',
                  label: context.t.common.wishlist,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  activeIcon: Icon(Icons.home),
                  // label: 'My Rent',
                  label: context.t.common.myRent,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.show_chart),
                  activeIcon: Icon(Icons.show_chart),
                  // label: 'Maintenance',
                  label: context.t.common.maintenance,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  activeIcon: Icon(Icons.person),
                  // label: 'Profile',
                  label: context.t.common.profile,
                ),
              ],
              elevation: 3.5,
            ),
          );
        },
        extendBodyBehindAppBar: true,
        drawer: Builder(
          builder: (newContext) {
            final _tabsRouter = AutoTabsRouter.of(newContext);
            return CustomNavigationDrawer(
              navigationTiles: navigationRoutes,
              bottomNavActiveIndex: _tabsRouter.activeIndex,
              onTap: (tile) async {
                scaffoldKey.currentState?.closeDrawer();

                if (tile.tileType == NavDrawerTileType.bottomNav) {
                  return setState(
                    () => setCurrentIndex(tile.bottomNavIndex!, _tabsRouter),
                  );
                }

                if (tile.tileType == NavDrawerTileType.action) {
                  if (tile.tileType.key == 'logout') {
                    return await SharedWidgets.handleSignOut(context);
                  }
                  return;
                }

                if (tile.tileType == NavDrawerTileType.menu && tile.route != null) {
                  context.router.push(tile.route!);
                  return;
                }
              },
            );
          },
        ),
      ),
    );
  }
}
