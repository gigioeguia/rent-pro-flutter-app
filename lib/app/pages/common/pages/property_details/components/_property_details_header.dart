import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconly/iconly.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:universal_image/universal_image.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../i18n/strings.g.dart';
import '../../../../../core/core.dart';
import '../../../../../widgets/widgets.dart';

import '../_property_details.dart';

class PropertyDetailsHeader extends ConsumerWidget {
  const PropertyDetailsHeader({
    super.key,
    required this.details,
    required this.imagePageController,
    required this.currentImageNotifier,
    required this.tabController,
    required this.onTabTap,
  });

  final PropertyDetails details;
  final PageController imagePageController;
  final ValueNotifier<int> currentImageNotifier;
  final TabController tabController;
  final void Function(int) onTabTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final widget = details;
    final propertyImages = <DynamicFileType>[
      ...(widget.data.property?.stepTwoData?.coverImages ?? [DynamicFileType(remote: '')]),
    ];
    final _theme = Theme.of(context);
    final _sectionHeader = _theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return SliverAppBar(
          pinned: true,
          backgroundColor: DAppColors.kSurfaceLight,
          foregroundColor: DAppColors.kOnSurfaceLight,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          leading: IconButton.filled(
            onPressed: context.router.maybePop,
            style: IconButton.styleFrom(
              backgroundColor: _theme.colorScheme.primaryContainer,
            ),
            icon: const Icon(Icons.arrow_back),
          ),
          actions: [
            if (!widget.isLandlord)
              IconButton.filledTonal(
                onPressed: () => widget.onFavTap?.call(!widget.isFav),
                icon: Icon(
                  widget.isFav ? Icons.favorite : Icons.favorite_outline,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: widget.isFav ? _theme.colorScheme.primary : null,
                ),
              ),
          ],
          expandedHeight: 560,
          flexibleSpace: FlexibleSpaceBar(
            background: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Image
                ConstrainedBox(
                  constraints: BoxConstraints.tightFor(height: 310),
                  child: PageView.builder(
                    controller: imagePageController,
                    itemCount: propertyImages.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () async => await showImagePreviewGallery(
                          context,
                          propertyImages,
                          initialIndex: index,
                        ),
                        child: UniversalImage(
                          propertyImages[index].remote ?? DAppImages.emptyImagePlaceholder,
                          fit: BoxFit.fitHeight,
                          placeholder: Image.asset(
                            DAppImages.emptyImagePlaceholder,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Header Info
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: ScaffoldBodyWrapper.borderRadius,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image Scroll
                      const SizedBox.square(dimension: 14),
                      SizedBox(
                        height: 52,
                        child: ValueListenableBuilder(
                          valueListenable: currentImageNotifier,
                          builder: (_, currentIndex, _) {
                            return ListView.separated(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                              scrollDirection: Axis.horizontal,
                              itemCount: propertyImages.length,
                              itemBuilder: (_, index) {
                                return GestureDetector(
                                  onTap: () async {
                                    return imagePageController.animateToPage(
                                      index,
                                      duration: Durations.medium1,
                                      curve: Curves.linear,
                                    );
                                  },
                                  child: AnimatedContainer(
                                    duration: Durations.short2,
                                    clipBehavior: Clip.antiAlias,
                                    constraints: BoxConstraints.tight(Size.square(48)),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      border: switch (index == currentIndex) {
                                        true => Border.all(
                                          color: DAppColors.kCompletedColor,
                                          strokeAlign: BorderSide.strokeAlignOutside,
                                          width: 1.25,
                                        ),
                                        _ => null,
                                      },
                                    ),
                                    child: UniversalImage(
                                      propertyImages[index].remote ?? DAppImages.emptyImagePlaceholder,
                                      placeholder: Image.asset(
                                        DAppImages.emptyImagePlaceholder,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (_, _) {
                                return const SizedBox.square(dimension: 10);
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox.square(dimension: 14),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Landlord
                            Row(
                              children: [
                                Expanded(
                                  child: Text.rich(
                                    context.t.pages.propertyDetails.extra.landlord(
                                      landlordName: TextSpan(
                                        text: widget.data.property?.landlord?.name ?? "N/A",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: _theme.colorScheme.onPrimaryContainer,
                                        ),
                                      ),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: _theme.textTheme.bodyLarge?.copyWith(
                                      color: _theme.colorScheme.secondary,
                                    ),
                                  ),
                                ),

                                // Property Visibility Switcher
                                if (widget.isLandlord) ...[
                                  Skeleton.shade(
                                    child: SizedBox(
                                      height: 26,
                                      width: 38,
                                      child: FittedBox(
                                        fit: BoxFit.fitHeight,
                                        child: Switch(
                                          value: widget.isActive,
                                          onChanged: switch (widget.propertyStatus) {
                                            PropertyStatus.active || PropertyStatus.inactive => widget.onPublish,
                                            _ => null,
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox.square(dimension: 4),

                            // Property Title
                            Text(
                              widget.data.property?.stepTwoData?.adTitle ?? "N/A",
                              style: _sectionHeader?.copyWith(fontSize: 20),
                            ),
                            const SizedBox.square(dimension: 4),

                            // Rent / Sale Price
                            _buildRentOrPrice(context),
                            const SizedBox.square(dimension: 8),

                            Row(
                              children: [
                                // Chips
                                Expanded(
                                  child: Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children: [
                                      // Property For Label (Rent/Sale)
                                      _buildLabelChip(
                                        widget.propertyType.label(context),
                                        seedColor: widget.propertyType.labelColor,
                                      ),

                                      // Property Category Label
                                      _buildLabelChip(
                                        widget.data.property?.category?.label(context) ?? "N/A",
                                        seedColor: _theme.colorScheme.primary,
                                      ),
                                    ],
                                  ),
                                ),

                                // Rating Overview
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional.centerEnd,
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          const WidgetSpan(
                                            child: Icon(
                                              IconlyBold.star,
                                              size: 16,
                                              color: DAppColors.kPendingColor,
                                            ),
                                          ),
                                          context.t.pages.propertyDetails.extra.ratingReviews(
                                            rating: TextSpan(
                                              text: ' ${widget.data.ratings.average.commaSeparated()}',
                                            ),
                                            reviews: (p0) {
                                              return TextSpan(
                                                text: '(${widget.data.ratings.total} $p0)',
                                                style: TextStyle(
                                                  color: _theme.colorScheme.secondary,
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox.square(dimension: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight),
            child: ClipRRect(
              borderRadius: BorderRadiusDirectional.vertical(
                top: Radius.circular(30),
              ),
              child: ColoredBox(
                color: const Color(0xffECF1F9),
                child: TabBar(
                  controller: tabController,
                  isScrollable: true,
                  indicatorSize: TabBarIndicatorSize.label,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  dividerHeight: 2,
                  dividerColor: _theme.colorScheme.primary.withValues(alpha: 0.15),
                  tabs: [
                    ...[
                      (label: context.t.common.about, icon: IconlyBold.shield_done),
                      (label: context.t.common.propertyInfo, icon: IconlyBold.document),
                      (
                        label: widget.hasUnits ? context.t.common.units : context.t.common.features,
                        icon: IconlyBold.ticket_star,
                      ),
                      (label: context.t.common.floorPlans, icon: IconlyBold.graph),
                      if (widget.propertyType.isRent) ...[
                        (label: context.t.common.reviews, icon: IconlyBold.star),
                      ],
                    ].map((tab) {
                      return Tab(
                        height: kToolbarHeight,
                        icon: Icon(tab.icon),
                        text: tab.label,
                      );
                    }),
                  ],
                  onTap: onTabTap,
                ),
              ),
            ),
          ));
  }
  Widget _buildRentOrPrice(BuildContext context) {
    final widget = details;
    return Text.rich(
      TextSpan(
        text:
            (widget.propertyType.isRent
                ? (widget.data.property?.stepFourData?.rentAmount)?.quickCurrency()
                : widget.data.property?.stepFourData?.saleAmount?.compactCurrency()) ??
            "N/A",
        children: [
          TextSpan(
            text: widget.propertyType.isRent
                ? ' /1 Month'
                : ' (${(widget.data.property?.stepFourData?.saleAmount ?? 0).quickCurrency()})',
            style: const TextStyle(color: DAppColors.kSecondaryBorder),
          ),
        ],
      ),
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildLabelChip(String label, {Color? seedColor}) {
    return Builder(
      builder: (context) {
        final _theme = Theme.of(context);

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 3,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: seedColor?.withValues(
              alpha: 0.15,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: seedColor,
            ),
          ),
        );
      },
    );
  }

}
