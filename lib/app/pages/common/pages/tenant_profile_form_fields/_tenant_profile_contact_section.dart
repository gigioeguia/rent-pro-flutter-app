import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconly/iconly.dart';
import 'package:recase/recase.dart';

import '../../../../../i18n/strings.g.dart';
import '../../../../data/repositories/repositories.dart';
import '../../../../widgets/widgets.dart';
import '_tenant_profile_form_field_provider.dart';

class TenantProfileContactSection extends ConsumerWidget {
  const TenantProfileContactSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(tenantProfileFormFieldProvider);
    final _countryProvider = ref.watch(countryProvider);
    final _theme = Theme.of(context);
    final _cLabelStyle = _theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Country
        _countryProvider.when(
          skipLoadingOnRefresh: false,
          data: (data) {
            return DropdownButtonFormField<String?>(
              // hint: const Text('Select country'),
              hint: Text(context.t.form.country.hint.sentenceCase),
              decoration: InputDecoration(
                // labelText: 'Country',
                labelText: context.t.form.country.label,
              ),
              initialValue: controller.selectedCountry,
              isExpanded: true,
              items: [
                ...data.map((country) {
                  return DropdownMenuItem(
                    value: country.name,
                    child: Text(country.name ?? ''),
                  );
                }),
              ],
              onChanged: (v) => controller.selectedCountry = v,
            );
          },
          error: (err, _) => Text(err.toString()),
          loading: () => const CircularProgressIndicator(),
        ),
        const SizedBox.square(dimension: 20),

        // State
        TextFormField(
          controller: controller.stateController,
          keyboardType: TextInputType.streetAddress,
          autofillHints: const [AutofillHints.addressState],
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            // labelText: 'State',
            labelText: context.t.form.state.label,
            // hintText: 'Enter state name.',
            hintText: context.t.form.state.hint.sentenceCase,
          ),
        ),
        const SizedBox.square(dimension: 20),

        // City & Postal Code
        Row(
          children: [
            // Postal Code
            Expanded(
              child: TextFormField(
                controller: controller.postCodeController,
                keyboardType: TextInputType.text,
                autofillHints: const [AutofillHints.postalCode],
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  // labelText: 'Postal Code',
                  labelText: context.t.form.postalCode.label,
                  // hintText: 'Enter postal code.',
                  hintText: context.t.form.postalCode.hint.sentenceCase,
                ),
              ),
            ),
            const SizedBox.square(dimension: 16),

            // City
            Expanded(
              child: TextFormField(
                controller: controller.cityController,
                keyboardType: TextInputType.streetAddress,
                autofillHints: const [AutofillHints.addressState],
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  // labelText: 'City',
                  labelText: context.t.form.city.label,
                  // hintText: 'Enter city name.',
                  hintText: context.t.form.city.hint.sentenceCase,
                ),
              ),
            ),
          ],
        ),
        const SizedBox.square(dimension: 20),

        // Gender & Date of Birth
        Row(
          children: [
            // Date of Birth
            Expanded(
              child: DateFormField(
                controller: controller.dateOfBirthController,
                dateFormat: CustomDateFormat('yyyy-MM-dd'),
                lastDate: DateTime.now(),
                decoration: InputDecoration(
                  // labelText: 'Date of Birth',
                  labelText: context.t.form.date.label(label: context.t.common.dateOfBirth),
                  // hintText: 'Select date',
                  hintText: context.t.form.date.hint(label: context.t.common.dateOfBirth).sentenceCase,
                  suffixIcon: Icon(IconlyLight.calendar),
                ),
              ),
            ),
            const SizedBox.square(dimension: 16),

            // Gender
            Expanded(
              child: DropdownButtonFormField<String?>(
                // hint: const Text('Select gender'),
                hint: Text(context.t.form.gender.hint.sentenceCase),
                isExpanded: true,
                decoration: InputDecoration(
                  // labelText: 'Gender',
                  labelText: context.t.form.gender.label,
                ),
                initialValue: controller.selectedGender,
                items: [
                  ...{
                    "Male": context.t.enums.gender.male,
                    "Female": context.t.enums.gender.female,
                    "Other": context.t.enums.gender.other,
                  }.entries.map(
                    (gender) => DropdownMenuItem<String?>(
                      value: gender.key,
                      child: Text(gender.value),
                    ),
                  ),
                ],
                onChanged: (v) => controller.selectedGender = v,
              ),
            ),
          ],
        ),
        const SizedBox.square(dimension: 12),

        // Nominee
        ExpansionTile(
          key: const ValueKey('nominee-key'),
          controller: controller.nomineeSectionController,
          maintainState: true,
          visualDensity: const VisualDensity(
            horizontal: -4,
            vertical: -4,
          ),
          initiallyExpanded: true,
          shape: const Border(),
          // title: Text('Nominee', style: _cLabelStyle),
          title: Text(context.t.common.nominee, style: _cLabelStyle),
          tilePadding: EdgeInsetsDirectional.zero,
          childrenPadding: const EdgeInsetsDirectional.only(top: 12),
          children: [
            // Nominee Name
            TextFormField(
              controller: controller.nomineeNameController,
              keyboardType: TextInputType.name,
              autofillHints: const [AutofillHints.name],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: context.t.form.anyField.label(
                  label: context.t.common.nomineeName,
                ),
                hintText: context.t.form.anyField.hint(label: context.t.common.nomineeName).sentenceCase,
              ),
            ),
            const SizedBox.square(dimension: 20),

            // Nominee Email
            TextFormField(
              controller: controller.nomineeEmailController,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: context.t.form.anyField.label(
                  label: context.t.common.nomineeEmail,
                ),
                hintText: context.t.form.anyField.hint(label: context.t.common.nomineeEmail).sentenceCase,
              ),
              validator: (value) {
                if (controller.nomineeEmailController.text.isEmpty) {
                  return null;
                }

                if (value != null && !value.isEmail) {
                  return context.t.form.email.errors.invalid.sentenceCase;
                }

                return null;
              },
            ),
            const SizedBox.square(dimension: 20),

            // Nominee Mobile Number
            PhoneFormField(
              controller: controller.nomineeMobileNumberController,
              autofillHints: const [AutofillHints.telephoneNumber],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Nominee Mobile Number',
                labelText: context.t.form.anyField.label(
                  label: context.t.common.nomineeMobile.full,
                ),
                // hintText: 'Please enter mobile number',
                hintText: context.t.form.anyField.hint(label: context.t.common.mobileNumber).sentenceCase,
              ),
              selectedCountry: controller.nomineeSelectedCountryCode,
              onCountrySelect: controller.nomineeSelectCountryCode,
            ),
            const SizedBox.square(dimension: 20),
          ],
        ),
        const SizedBox.square(dimension: 8),

        // Emergency Contact
        ExpansionTile(
          key: const ValueKey('emergency-contact-key'),
          controller: controller.ecSectionController,
          maintainState: true,
          visualDensity: const VisualDensity(
            horizontal: -4,
            vertical: -4,
          ),
          initiallyExpanded: true,
          shape: const Border(),
          title: Text(context.t.common.emergencyContact, style: _cLabelStyle),
          tilePadding: EdgeInsetsDirectional.zero,
          childrenPadding: const EdgeInsetsDirectional.only(top: 12),
          children: [
            // Relation With You
            DropdownButtonFormField<String?>(
              hint: Text(
                context.t.form.anyDropdown.hint(label: context.t.common.relation).sentenceCase,
              ),
              decoration: InputDecoration(
                labelText: context.t.form.anyDropdown.label(
                  label: context.t.common.relationWithYou,
                ),
              ),
              initialValue: controller.ecSelectedRelation,
              isExpanded: true,
              items: [
                ...{
                  "Wife": context.t.enums.ecRelation.wife,
                  "Parent": context.t.enums.ecRelation.parent,
                  "Friend": context.t.enums.ecRelation.friend,
                  "Brother": context.t.enums.ecRelation.brother,
                  "Sister": context.t.enums.ecRelation.sister,
                  "Child": context.t.enums.ecRelation.child,
                }.entries.map((relation) {
                  return DropdownMenuItem(
                    value: relation.key,
                    child: Text(relation.value),
                  );
                }),
              ],
              onChanged: (v) => controller.ecSelectedRelation = v,
            ),
            const SizedBox.square(dimension: 20),

            // Name
            TextFormField(
              controller: controller.ecNameController,
              keyboardType: TextInputType.name,
              autofillHints: const [AutofillHints.name],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Name',
                labelText: context.t.form.anyField.label(label: context.t.common.name),
                // hintText: 'Enter name',
                hintText: context.t.form.anyField.hint(label: context.t.common.name).sentenceCase,
              ),
            ),
            const SizedBox.square(dimension: 20),

            // Mobile Number
            PhoneFormField(
              controller: controller.ecMobileNumberController,
              autofillHints: const [AutofillHints.telephoneNumber],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Mobile Number',
                labelText: context.t.form.mobileNumber.label,
                // hintText: 'Please enter mobile number',
                hintText: context.t.form.mobileNumber.hint.sentenceCase,
              ),
              selectedCountry: controller.ecSelectedCountryCode,
              onCountrySelect: controller.ecSelectCountryCode,
            ),
          ],
        ),
        const SizedBox.square(dimension: 8),

      ],
    );
  }
}
