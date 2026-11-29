import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:recase/recase.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:universal_image/universal_image.dart';

import '../../../../../../i18n/strings.g.dart';
import '../../../../../core/core.dart';
import '../../../../../data/models/models.dart' as model;
import '../../../../../widgets/widgets.dart';

import '../_property_details.dart';
import '_helper_builders.dart';
import 'mortgage_calculator/_mortgage_calculator.dart';
class PropertyDetailsInfo extends StatelessWidget {
  const PropertyDetailsInfo({super.key, required this.details, required this.syncSectionKeys});

  final PropertyDetails details;
  final List<GlobalKey> syncSectionKeys;

  @override
  Widget build(BuildContext context) {
    final widget = details;
    final _theme = Theme.of(context);
    final _sectionHeader = _theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return SliverMainAxisGroup(
      slivers: [
        // Rejected Message [visible only to landlord]
        if (widget.propertyStatus == PropertyStatus.rejected && widget.rejectReason != null) ...[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            sliver: SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xffFFEBEB),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      IconlyLight.info_circle,
                      color: widget.propertyStatus?.statusColor,
                    ),
                    const SizedBox.square(dimension: 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.rejectReason?.key ?? 'N/A',
                            style: _theme.textTheme.bodyMedium,
                          ),
                          const SizedBox.square(dimension: 4),
                          Text(
                            widget.rejectReason?.value ?? 'N/A',
                            style: _theme.textTheme.bodyMedium?.copyWith(
                              color: _theme.colorScheme.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],

        // About Section
        SliverToBoxAdapter(
          key: syncSectionKeys[0],
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Description
                Text(
                  context.t.common.description,
                  style: _sectionHeader,
                ),
                const SizedBox.square(dimension: 8),
                ReadMore2(
                  widget.data.property?.stepTwoData?.description ?? "N/A",
                  textStyle: _theme.textTheme.bodyMedium?.copyWith(
                    color: _theme.colorScheme.secondary,
                  ),
                  handleStyle: TextStyle(
                    color: _theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox.square(dimension: 8),

                // Mortgage Loan
                if (!widget.propertyType.isRent) ...[
                  ListTile(
                    tileColor: const Color(0xffF9FAFB),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    visualDensity: VisualDensity.compact,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: const Color(0xffF4F5F7)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    titleTextStyle: _theme.textTheme.bodyMedium?.copyWith(
                      color: DAppColors.kSecondaryBorder,
                    ),
                    subtitleTextStyle: _theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: _theme.colorScheme.primary.withValues(alpha: 0.1),
                      ),
                      child: Icon(
                        IconlyLight.calendar,
                        color: _theme.colorScheme.primary,
                      ),
                    ),
                    title: const Text('Mortgage Loan'),
                    subtitle: Text((widget.data.property?.stepFourData?.saleAmount ?? 0).quickCurrency()),
                    trailing: Skeleton.unite(
                      child: OutlinedButton(
                        onPressed: () async {
                          return showMortgageInputModal(
                            context,
                            baseAmount: widget.data.property?.stepFourData?.saleAmount ?? 0,
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: DAppColors.kSecondaryBorder,
                            width: 1.25,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          foregroundColor: const Color(0xff1A1A1A),
                        ),
                        child: const Text('Calculate'),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // Property Info Section
        SliverToBoxAdapter(
          key: syncSectionKeys[1],
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Property Info
                Text(
                  "Property Info",
                  style: _sectionHeader,
                ),
                const SizedBox.square(dimension: 8),
                ...[
                  (
                    label: "Property ID",
                    value: widget.data.property?.puid,
                  ),
                  (
                    label: "Property Address",
                    value: PropertyCardData.buildAddress([
                      widget.data.property?.stepTwoData?.address,
                      widget.data.property?.stepTwoData?.city,
                      widget.data.property?.stepTwoData?.state,
                    ], separator: ', '),
                  ),
                  if (!widget.hasUnits) ...[
                    (
                      label: "House Type",
                      value: widget.data.property?.stepThreeData?.houseTypeName,
                    ),
                    (
                      label: "Building Name",
                      value: widget.data.property?.stepThreeData?.buildingName,
                    ),
                    (
                      label: "Residential Type",
                      value: widget.data.property?.stepThreeData?.residentialType,
                    ),
                    (
                      label: "Furnishings",
                      value: widget.data.property?.stepThreeData?.furnishings,
                    ),
                    (
                      label: "Bedroom",
                      value: widget.data.property?.stepThreeData?.bedrooms,
                    ),
                    (
                      label: "Bathroom",
                      value: widget.data.property?.stepThreeData?.bathrooms,
                    ),
                    (
                      label: "Kitchen",
                      value: widget.data.property?.stepThreeData?.kitchens,
                    ),
                    (
                      label: "Balcony",
                      value: widget.data.property?.stepThreeData?.balcony,
                    ),
                    (
                      label: "Condition",
                      value: widget.data.property?.stepThreeData?.condition,
                    ),
                    (
                      label: "Floor Range",
                      value: widget.data.property?.stepThreeData?.floorRange,
                    ),
                    (
                      label: "Parking Lot",
                      value: widget.data.property?.stepThreeData?.parkingLot,
                    ),
                    (
                      label: "Lot Number",
                      value: widget.data.property?.stepThreeData?.lotNumber,
                    ),
                    (
                      label: "Property Size",
                      value: widget.data.property?.getPropertySize(widget.data.property?.category?.value),
                    ),
                    (
                      label: "Property Type",
                      value: widget.data.property?.stepThreeData?.propertyType,
                    ),
                    (
                      label: "Tenant Preference",
                      value: widget.data.property?.stepThreeData?.tenantPreference?.map((e) => e.titleCase).join(', '),
                    ),
                  ],
                ].whereType<KeyValueRowData>().map((entry) {
                  return KeyValueRow(
                    title: entry.label,
                    titleStyle: _theme.textTheme.bodyMedium?.copyWith(
                      color: DAppColors.kSecondaryBorder,
                    ),
                    description: entry.value,
                    descriptionStyle: _theme.textTheme.bodyMedium,
                    titleFlex: 3,
                    descriptionFlex: 5,
                    bottomSpace: 8,
                  );
                }),
              ],
            ),
          ),
        ),

        // Feature/Units Section
        SliverToBoxAdapter(
          key: syncSectionKeys[2],
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: widget.hasUnits
                ? UnitBuilder(
                    propertyType: widget.propertyType,
                    units: model.UnitOrFlatPropertyStepThreeModel(
                      units: List.generate(
                        (widget.data.property?.stepThreeData as model.UnitOrFlatPropertyStepThreeModel?)
                                ?.units
                                ?.length ??
                            0,
                        (index) => [...(widget.data.property?.stepThreeData as dynamic).units][index],
                      ),
                    ),
                    pricing: model.UnitOrFlatRentPricing(
                      rentPricingData: List.generate(
                        (widget.data.property?.stepThreeData as model.UnitOrFlatPropertyStepThreeModel?)
                                ?.units
                                ?.length ??
                            0,
                        (index) => [...?(widget.data.property?.stepFourData as dynamic)?.rentPricingData][index],
                      ),
                    ),
                    selectedUnit: widget.selectedUnit,
                    onSelectUnit: widget.onSelectUnit,
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PricingBuilder(
                        propertyType: widget.propertyType,
                        pricingData: widget.data.property?.stepFourData ?? model.AddPropertyStepFourModel(),
                      ),

                      FeaturesBuilder(
                        facilities: [...?widget.data.property?.stepThreeData?.facilities],
                        amenities: [...?widget.data.property?.stepThreeData?.amenities],
                      ),
                    ],
                  ),
          ),
        ),

        // Floor Plan Section
        SliverToBoxAdapter(
          key: syncSectionKeys[3],
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Floor Plan
                Text(
                  context.t.common.floorPlans,
                  style: _sectionHeader,
                ),
                const SizedBox.square(dimension: 8),

                ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                    side: BorderSide(
                      color: _theme.colorScheme.secondary.withValues(
                        alpha: 0.20,
                      ),
                    ),
                  ),
                  leading: SizedBox.square(
                    dimension: 55,
                    child: UniversalImage(
                      widget.data.property?.stepTwoData?.floorPlanImage?.remote ?? DAppImages.emptyImagePlaceholder,
                      placeholder: Image.asset(
                        DAppImages.emptyImagePlaceholder,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(
                    widget.data.property?.getPropertySize(widget.data.property?.category?.value) ?? "N/A",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
