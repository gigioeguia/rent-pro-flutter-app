import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recase/recase.dart';

import '../../../../../i18n/strings.g.dart';
import '_tenant_profile_form_field_provider.dart';

class VehicleFormFields extends StatelessWidget {
  const VehicleFormFields({super.key, required this.formProvider});
  final VehicleFormProvider formProvider;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, ref, _) {
        final controller = ref.watch(formProvider);
        return Form(
          key: controller.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Vehicle Type
              DropdownButtonFormField<String?>(
                // hint: const Text('Select vehicle type'),
                hint: Text(
                  context.t.form.anyDropdown.label(label: context.t.common.vehiclesType).sentenceCase,
                ),
                decoration: InputDecoration(
                  // labelText: 'Vehicles Type',
                  labelText: context.t.form.anyDropdown.label(
                    label: context.t.common.vehiclesType,
                  ),
                ),
                initialValue: controller.vehicleType,
                isExpanded: true,
                items: [
                  ...{
                    "Car": context.t.enums.vehicleType.car,
                    "Motorcycles": context.t.enums.vehicleType.motorcycles,
                    "Lorry": context.t.enums.vehicleType.lorry,
                  }.entries.map(
                    (type) => DropdownMenuItem(
                      value: type.key,
                      child: Text(type.value),
                    ),
                  ),
                ],
                onChanged: (v) => controller.vehicleType = v,
                validator: (value) {
                  if (controller.isRequired) {
                    if (value == null || value.trim().isEmpty) {
                      // return 'Please select vehicle type.';
                      return context.t.form.anyDropdown.errors
                          .required(label: context.t.common.vehiclesType)
                          .sentenceCase;
                    }
                  }
                  return null;
                },
              ),
              const SizedBox.square(dimension: 20),

              // Registration No
              TextFormField(
                controller: controller.registrationNoController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  // labelText: 'Registration No',
                  labelText: context.t.form.anyField.label(
                    label: context.t.common.vehicleRegistrationNo.short,
                  ),
                  // hintText: 'Enter Plate number',
                  hintText: context.t.form.anyField
                      .hint(label: context.t.common.vehicleRegistrationNo.alt)
                      .sentenceCase,
                ),
                validator: (value) {
                  if (controller.isRequired) {
                    if (value == null || value.trim().isEmpty) {
                      // return "Please enter vehicle registration number";

                      return context.t.form.anyField.errors
                          .required(
                            label: context.t.common.vehicleRegistrationNo.normal,
                          )
                          .sentenceCase;
                    }
                  }
                  return null;
                },
              ),
              const SizedBox.square(dimension: 20),

              // Vehicles Brand
              TextFormField(
                controller: controller.vehicleBrandController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  // labelText: 'Vehicles Brand',
                  labelText: context.t.form.anyField.label(
                    label: context.t.common.vehicleBrand,
                  ),
                  // hintText: 'Enter Vehicles Brand',
                  hintText: context.t.form.anyField.hint(label: context.t.common.vehicleBrand).sentenceCase,
                ),
                validator: (value) {
                  if (controller.isRequired) {
                    if (value == null || value.trim().isEmpty) {
                      // return "Please enter vehicle brand";
                      return context.t.form.anyField.errors.required(label: context.t.common.vehicleBrand).sentenceCase;
                    }
                  }
                  return null;
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
