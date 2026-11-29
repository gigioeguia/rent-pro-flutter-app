import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconly/iconly.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../data/models/models.dart' as model;
import '../../../../../i18n/strings.g.dart';
import '../../../../core/core.dart';
import '../../../../widgets/widgets.dart';
import 'components/_property_details_header.dart';
import 'components/_property_details_info.dart';

class PropertyDetails extends ConsumerStatefulWidget {
  const PropertyDetails.tenant({
    super.key,
    required this.data,
    required this.propertyType,
    this.fromDateController,
    this.toDateController,
    this.isFav = false,
    this.onFavTap,
    this.hasUnits = true,
    this.selectedUnit,
    this.onSelectUnit,
    required this.tenantId,
    this.onReview,
  }) : _isLandlord = false,
       isActive = false,
       onPublish = null,
       propertyStatus = null,
       rejectReason = null;

  const PropertyDetails.landlord({
    super.key,
    required this.data,
    required this.propertyType,
    this.isActive = false,
    this.onPublish,
    this.propertyStatus,
    this.rejectReason,
    this.hasUnits = true,
  }) : _isLandlord = true,
       fromDateController = null,
       toDateController = null,
       isFav = false,
       onFavTap = null,
       selectedUnit = null,
       onSelectUnit = null,
       onReview = null,
       tenantId = null;

  static Widget loading({Key? key}) {
    return Skeletonizer(
      key: key,
      child: PropertyDetails.landlord(
        data: model.PropertyResponseModel(),
        propertyType: PropertyType.sale,
      ),
    );
  }

  final model.PropertyResponseModel data;
  final PropertyType propertyType;
  final bool hasUnits;

  //------------------------Lanlord Props------------------------//
  final bool _isLandlord;
  bool get isLandlord => _isLandlord;
  final bool isActive;
  final void Function(bool value)? onPublish;
  final PropertyStatus? propertyStatus;
  final MapEntry<String, String>? rejectReason;
  //------------------------Lanlord Props------------------------//

  //------------------------Tenant Props------------------------//
  final int? selectedUnit;
  final ValueChanged<int?>? onSelectUnit;
  final TextEditingController? fromDateController;
  final TextEditingController? toDateController;
  final bool isFav;
  final void Function(bool value)? onFavTap;
  final int? tenantId;
  final ValueChanged<model.PropertyReview?>? onReview;
  //------------------------Tenant Props------------------------//

  @override
  ConsumerState<PropertyDetails> createState() => _PropertyDetailsState();
}

class _PropertyDetailsState extends ConsumerState<PropertyDetails>
    with SingleTickerProviderStateMixin, TabScrollSyncMixin {
  //------------------------Scroll Sync Func------------------------//
  late final ScrollController _scrollController;
  late final TabController _tabController;
  @override
  double get centerOffset => 100;

  @override
  int get syncSectionCount {
    return widget.propertyType.isRent ? 5 : 4;
  }

  @override
  ScrollController get scrollController => _scrollController;

  @override
  TabController get tabController => _tabController;
  //------------------------Scroll Sync Func------------------------//

  //------------------------Image Slider------------------------//
  final currentImageNotifier = ValueNotifier(0);
  final imagePageController = PageController();
  late final propertyImages = <DynamicFileType>[
    ...(widget.data.property?.stepTwoData?.coverImages ?? [DynamicFileType(remote: '')]),
  ];
  //------------------------Image Slider------------------------//

  @override
  void initState() {
    _scrollController = ScrollController();
    _tabController = TabController(length: syncSectionCount, vsync: this);
    imagePageController.addListener(() {
      currentImageNotifier.value = imagePageController.page?.round() ?? 0;
    });

    super.initState();
    initScrollSync();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _tabController.dispose();
    imagePageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _theme = Theme.of(context);

    final _sectionHeader = _theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        // Header Section
        PropertyDetailsHeader(
          details: widget,
          imagePageController: imagePageController,
          currentImageNotifier: currentImageNotifier,
          tabController: tabController,
          onTabTap: onTabTap,
        ),

        // Rejected/Info Section
        PropertyDetailsInfo(details: widget, syncSectionKeys: syncSectionKeys),

        // Reviews Section [only visible when property if for rent]
        if (widget.propertyType.isRent) ...[
          // Application Form (only visible to tenant)
          if (!widget._isLandlord) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Select Rental period
                    Text(
                      context.t.pages.propertyDetails.extra.selectRentalPeriod,
                      style: _theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox.square(dimension: 16),
                    Row(
                      children: [
                        // From Date
                        Expanded(
                          child: DateFormField(
                            controller: widget.fromDateController,
                            dateFormat: CustomDateFormat('yyyy-MM-dd'),
                            decoration: InputDecoration(
                              labelText: context.t.form.date.label(
                                label: context.t.common.fromDate,
                              ),
                              hintText: context.t.form.date.hint(
                                label: context.t.common.fromDate,
                              ),
                              suffixIcon: Icon(IconlyLight.calendar),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.t.form.date.errors.required(
                                  label: context.t.common.fromDate,
                                );
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox.square(dimension: 16),

                        // To Date
                        Expanded(
                          child: DateFormField(
                            controller: widget.toDateController,
                            dateFormat: CustomDateFormat('yyyy-MM-dd'),
                            decoration: InputDecoration(
                              labelText: context.t.form.date.label(
                                label: context.t.common.toDate,
                              ),
                              hintText: context.t.form.date.hint(
                                label: context.t.common.toDate,
                              ),
                              suffixIcon: Icon(IconlyLight.calendar),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.t.form.date.errors.required(
                                  label: context.t.common.toDate,
                                );
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox.square(dimension: 8),

                    // Terms & Conditions
                    const TermsConditionsFormField(),
                  ],
                ),
              ),
            ),
          ],

          SliverFillRemaining(
            key: syncSectionKeys[4],
            hasScrollBody: false,
            fillOverscroll: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          context.t.common.reviews,
                          style: _sectionHeader,
                        ),
                      ),
                      if (!widget._isLandlord && widget.data.canReview) ...[
                        Flexible(
                          child: InkWell(
                            onTap: () => widget.onReview?.call(null),
                            child: Text(
                              context.t.pages.propertyDetails.extra.writeAReview,
                              style: _theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: _theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox.square(dimension: 10),
                  Column(
                    spacing: widget.data.reviews?.isEmpty == true ? 0 : 16,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ...?widget.data.reviews?.map((review) {
                        return ReviewCard(
                          data: ReviewCardData(
                            userImage: review.tenant?.image?.remote,
                            userName: review.tenant?.name ?? 'N/A',
                            date: review.createdAt,
                            rating: (review.review ?? 0).toDouble(),
                            description: review.comment ?? "N/A",
                          ),
                          onEdit: switch (widget.tenantId) {
                            final id when id == review.tenantId => () => widget.onReview?.call(review),
                            _ => null,
                          },
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],

        SliverToBoxAdapter(child: const SizedBox.square(dimension: 16)),
      ],
    );
  }

}
