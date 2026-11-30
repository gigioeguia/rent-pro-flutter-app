import 'package:auto_route/auto_route.dart';
import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:material_ui/material_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../../i18n/strings.g.dart';
import '../../../../core/core.dart';
import '../../../../data/repositories/repositories.dart';
import '../../../../routes/app_routes.gr.dart';
import '../../../../widgets/widgets.dart';
import 'components/components.dart';

part '_tenant_maintenance_list_view_provider.dart';

@RoutePage()
class TenantMaintenanceListView extends ConsumerWidget {
  const TenantMaintenanceListView({super.key, this.scaffoldKey});
  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(tenantMaintenanceListViewProvider);

    return Scaffold(
      appBar: CustomAppBar(
        // title: const Text('Maintenance List'),
        title: Text(context.t.common.maintenanceList),
        scaffoldKey: scaffoldKey,
      ),
      body: ScaffoldBodyWrapper(
        body: RefreshIndicator(
          onRefresh: () => Future.sync(controller.pagingController.refresh),
          child: Column(
            children: [
              // Searh Field
              TextField(
                controller: controller.searchController,
                decoration: CustomFieldStyles.kSearchDecoration(
                  // hintText: 'Search...',
                  hintText: context.t.common.searchHint,
                ),
                onChanged: (_) => Future.delayed(
                  Durations.medium3,
                ).whenComplete(controller.pagingController.refresh),
              ).fMarginLTRB(24, 24, 24, 0),

              // Maintenance List
              Expanded(
                child: PagingListener(
                  controller: controller.pagingController,
                  builder: (context, state, fetchNextPage) => PagedListView.separated(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      24,
                      16,
                      24,
                      80,
                    ),
                    state: state,
                    fetchNextPage: fetchNextPage,
                    builderDelegate: PagedChildBuilderDelegate<Maintenance>(
                      itemBuilder: (_, item, _) {
                        return MaintenanceCard(
                          data: item,
                          onTap: (id) async {
                            // ignore: unused_local_variable
                            final _result = await context.router.push(
                              TenantMaintenanceDetailsRoute(id: id),
                            );
                            return;
                          },
                        );
                      },
                      noItemsFoundIndicatorBuilder: (context) {
                        return SizedBox(
                          height: MediaQuery.sizeOf(context).width,
                          width: double.maxFinite,
                          child: EmptyWidget(
                            replaceDefault: false,
                            child: SizedBox.shrink(),
                            emptyBuilder: (context) {
                              return RetryButtons.scrollView(
                                // 'No maintenance found! You can create maintenance request to see that here.',
                                context.t.exceptions.noStatusMaintenantFound.tenant,
                                onAction: () => Future.sync(
                                  controller.pagingController.refresh,
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                    separatorBuilder: (_, _) {
                      return const SizedBox.square(dimension: 16);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          return await context.router.push<void>(
            TenantManageMaintenanceRoute(),
          );
        },
      ),
    ).unfocusPrimary();
  }
}
