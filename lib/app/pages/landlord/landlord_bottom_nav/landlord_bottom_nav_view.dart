import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as fm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../i18n/strings.g.dart';
import '../../../data/repositories/repositories.dart';
import '../../../core/core.dart';
import '../../../routes/app_routes.gr.dart';
import '../../../widgets/widgets.dart';
import '../../common/widgets/widgets.dart';

@RoutePage()
class LandlordBottomNavView extends ConsumerStatefulWidget {
  const LandlordBottomNavView({super.key});

  @override
  ConsumerState<LandlordBottomNavView> createState() => _LandlordBottomNavViewState();
}

class _LandlordBottomNavViewState extends ConsumerState<LandlordBottomNavView> {
  final scaffoldKey = fm.GlobalKey<fm.ScaffoldState>();

  int currentIndex = 0;
  void setCurrentIndex(int index, TabsRouter tabsRouter) {
    setState(() {
      currentIndex = index;
      tabsRouter.setActiveIndex(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Durations.extralong4, _showSubscriptionDialogIfNeeded);

    final _theme = Theme.of(context);

    return BackButtonInvoker(
      showFloating: true,
      child: AutoTabsScaffold(
        scaffoldKey: scaffoldKey,
        animationDuration: Duration.zero,
        backgroundColor: DAppColors.kSurfaceLight,
        routes: [
          LandlordHomeRoute(scaffoldKey: scaffoldKey),
          LandlordApplicationListRoute(scaffoldKey: scaffoldKey),
          LandlordPropertyListRoute(scaffoldKey: scaffoldKey),
          LandlordMaintenanceListRoute(scaffoldKey: scaffoldKey),
          LandlordSettingsRoute(scaffoldKey: scaffoldKey),
        ],
        bottomNavigationBuilder: (btx, tabsRouter) {
          return BottomNavigationBar(
            currentIndex: tabsRouter.activeIndex,
            onTap: (value) => setCurrentIndex(value, tabsRouter),
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: TextStyle(fontSize: 12),
            backgroundColor: _theme.colorScheme.primaryContainer,
            elevation: 1,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home),
                activeIcon: const Icon(Icons.home),
                // label: 'Home',
                label: context.t.common.home,
                tooltip: context.t.common.home,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.send),
                activeIcon: const Icon(Icons.send),
                // label: 'Application',
                label: context.t.common.application,
                tooltip: context.t.common.application,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.add_circle),
                activeIcon: const Icon(Icons.add_circle),
                // label: 'My Property',
                label: context.t.common.myProperty,
                tooltip: context.t.common.myProperty,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.show_chart),
                activeIcon: Icon(Icons.show_chart),
                // label: 'Maintenance',
                label: context.t.common.maintenance,
                tooltip: context.t.common.maintenance,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person),
                activeIcon: const Icon(Icons.person),
                // label: 'Profile',
                label: context.t.common.profile,
                tooltip: context.t.common.profile,
              ),
            ],
          );
        },
        extendBodyBehindAppBar: true,
        drawer: Builder(
          builder: (newContext) {
            final _tabsRouter = AutoTabsRouter.of(newContext);
            return CustomNavigationDrawer(
              navigationTiles: [
                NavDrawerTileItem(
                  // title: "Home",
                  title: context.t.common.home,
                  icon: Icons.home,
                  tileType: NavDrawerTileType.bottomNav,
                  bottomNavIndex: 0,
                ),
                NavDrawerTileItem(
                  // title: "Dashboard",
                  title: context.t.common.dashboard,
                  icon: Icons.category,
                  route: LandlordDashboardRoute(),
                ),
                NavDrawerTileItem(
                  // title: "Tenants",
                  title: context.t.common.tenants,
                  icon: Icons.person_3,
                  route: TenantListRoute(),
                ),
                NavDrawerTileItem(
                  // title: "Maintenance",
                  title: context.t.common.maintenance,
                  icon: Icons.show_chart,
                  tileType: NavDrawerTileType.submenu,
                  submenu: [
                    NavDrawerTileItem(
                      // title: "Maintenance List",
                      title: context.t.common.maintenanceList,
                      route: LandlordMaintenanceListRoute(scaffoldKey: scaffoldKey),
                      bottomNavIndex: 3,
                      tileType: NavDrawerTileType.bottomNav,
                    ),
                    NavDrawerTileItem(
                      // title: "Maintenance Report",
                      title: context.t.common.maintenanceReport,
                      route: const LandlordMaintenanceReportRoute(),
                    ),
                  ],
                ),
                NavDrawerTileItem(
                  // title: "Labor",
                  title: context.t.common.labor,
                  icon: Icons.person_2,
                  route: LandlordLaborListRoute(),
                ),
                NavDrawerTileItem(
                  // title: "Applications",
                  title: context.t.common.applications,
                  icon: Icons.send,
                  tileType: NavDrawerTileType.bottomNav,
                  bottomNavIndex: 1,
                ),
                NavDrawerTileItem(
                  // title: "Rent Invitation",
                  title: context.t.common.rentInvitation,
                  icon: Icons.description,
                  route: LandlordRentInvitationListRoute(),
                ),
                NavDrawerTileItem(
                  // title: "Payment",
                  title: context.t.common.payment,
                  icon: Icons.account_balance_wallet,
                  tileType: NavDrawerTileType.submenu,
                  submenu: [
                    NavDrawerTileItem(
                      // title: "Rent Payment",
                      title: context.t.common.rentPayment,
                      route: const LandlordRentPaymentListRoute(),
                    ),
                    NavDrawerTileItem(
                      // title: "Deposit & Utility Payment",
                      title: context.t.common.depositUtilityPayment,
                      route: const LandlordDepositUtilityPaymentListRoute(),
                    ),
                    NavDrawerTileItem(
                      title: context.t.common.refundRequest,
                      route: const LandlordRefundRequestListRoute(),
                    ),
                  ],
                ),
                NavDrawerTileItem(
                  // title: "Withdraw Request",
                  title: context.t.common.withdrawRequest,
                  icon: Icons.check_box,
                  route: LandlordWithdrawRequestRoute(),
                ),
                NavDrawerTileItem(
                  title: context.t.common.facilities,
                  icon: DAppSvgIcons.sidebar.facility.path,
                  route: const LandlordFacilityListRoute(),
                ),
                NavDrawerTileItem(
                  title: context.t.common.amenities,
                  icon: DAppSvgIcons.sidebar.amenity.path,
                  route: const LandlordAmenitiesListRoute(),
                ),

                NavDrawerTileItem(
                  // title: "Log Out",
                  title: context.t.common.logout,
                  icon: Icons.logout,
                  tileType: NavDrawerTileType.createAction('logout'),
                ),
              ],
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

  Future<void> _showSubscriptionDialogIfNeeded() async {
    final userState = ref.read(userRepositoryProvider).value;

    if (userState?.isPlanExpired == true && context.mounted) {
      if (context.router.current.name != LandlordBottomNavRoute.name) {
        return;
      }

      return await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (popContext) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            actionsPadding: const EdgeInsets.all(12),
            title: Text(context.t.prompt.subscriptionModal.title),
            content: Text(context.t.prompt.subscriptionModal.message),
            actions: [
              TextButton(
                onPressed: () async {
                  Navigator.of(popContext).pop();
                  return context.router.push<void>(const SubscriptionListRoute()).whenComplete(() => setState(() {}));
                },
                child: Text(context.t.common.subscribe),
              ),
            ],
          );
        },
      );
    }
  }
}
