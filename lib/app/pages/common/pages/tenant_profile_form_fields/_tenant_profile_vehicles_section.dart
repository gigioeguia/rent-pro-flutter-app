import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../i18n/strings.g.dart';
import '_tenant_profile_form_field_provider.dart';
import '_vehicle_form_fields.dart';

class TenantProfileVehiclesSection extends ConsumerWidget {
  const TenantProfileVehiclesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(tenantProfileFormFieldProvider);
    final _theme = Theme.of(context);
    final _cLabelStyle = _theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Vehicles Information (Optional)
        ExpansionTile(
          key: const ValueKey('vehicles-information-key'),
          controller: controller.wVehiclesSectionController,
          maintainState: true,
          visualDensity: const VisualDensity(
            horizontal: -4,
            vertical: -4,
          ),
          initiallyExpanded: true,
          shape: const Border(),
          // title: Text('Vehicles Information (Optional)', style: _cLabelStyle),
          title: Text(context.t.common.vehiclesInfo.optional, style: _cLabelStyle),
          tilePadding: EdgeInsetsDirectional.zero,
          childrenPadding: const EdgeInsetsDirectional.only(top: 12),
          children: [
            // Vehicle
            ...List.generate(
              controller.vehiclesInfo.length,
              (index) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '#${index + 1} ${context.t.common.vehicle}',
                          style: _theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => controller.handleRemovingVehicle(index),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${context.t.action.remove} ',
                                style: _theme.inputDecorationTheme.errorStyle,
                              ),
                              Icon(
                                Icons.remove_circle_outline_outlined,
                                size: 18,
                                color: _theme.inputDecorationTheme.errorStyle?.color,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox.square(dimension: 16),
                    VehicleFormFields(
                      formProvider: controller.vehiclesInfo[index],
                    ),
                  ],
                ).fMarginOnly(
                  bottom: index + 1 == controller.vehiclesInfo.length ? 16 : 20,
                );
              },
            ),
            GestureDetector(
              onTap: () {
                final _result = controller.handleAddingNewVehicle();
                if (_result != null) {
                  if (_result.isFailure) {
                    showCustomSnackBar(
                      context,
                      content: Text(_result.left!),
                      customSnackBarType: CustomOverlayType.info,
                    );
                    return;
                  }
                }
              },
              child: Row(
                children: [
                  const Icon(Icons.add_circle_outline_outlined),
                  const SizedBox.square(dimension: 8),
                  // Text('Add New Vehicles')
                  Flexible(
                    child: Text(
                      context.t.common.addNewVechicle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox.square(dimension: 20),

      ],
    );
  }
}
