import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recase/recase.dart';

import '../../../../../i18n/strings.g.dart';
import '../../../../core/core.dart';
import '../../../../data/repositories/repositories.dart';
import '../../../../widgets/widgets.dart';
import '_tenant_profile_form_field_provider.dart';

class TenantProfileEmploymentSection extends ConsumerWidget {
  const TenantProfileEmploymentSection({super.key});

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
        // Company for Company type tenants
        if (controller.tenantType == TenantProfileType.company) ...[
          ExpansionTile(
            key: const ValueKey('company-key'),
            controller: controller.cCompanySectionController,
            visualDensity: const VisualDensity(
              horizontal: -4,
              vertical: -4,
            ),
            initiallyExpanded: true,
            shape: const Border(),
            // title: Text('Company', style: _cLabelStyle),
            title: Text(context.t.common.company, style: _cLabelStyle),
            tilePadding: EdgeInsetsDirectional.zero,
            childrenPadding: const EdgeInsetsDirectional.only(top: 12),
            children: [
              // Company Name
              TextFormField(
                controller: controller.cCompanyNameController,
                keyboardType: TextInputType.name,
                autofillHints: const [AutofillHints.name],
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  // labelText: 'Company Name',
                  labelText: context.t.form.anyField.label(
                    label: context.t.common.companyName,
                  ),
                  // hintText: 'Enter company name',
                  hintText: context.t.form.anyField.hint(label: context.t.common.companyName).sentenceCase,
                ),
              ),
              const SizedBox.square(dimension: 20),

              // Company SSM No
              TextFormField(
                controller: controller.cCompanySSMController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  // labelText: 'Company SSM No',
                  labelText: context.t.form.anyField.label(
                    label: context.t.common.companySSMNo,
                  ),
                  // hintText: 'Enter company ssm no',
                  hintText: context.t.form.anyField.hint(label: context.t.common.companySSMNo).sentenceCase,
                ),
              ),
            ],
          ),
          const SizedBox.square(dimension: 8),
        ],

        // Workplace
        ExpansionTile(
          key: const ValueKey('workplace-key'),
          controller: controller.wCompanySectionController,
          maintainState: true,
          visualDensity: const VisualDensity(
            horizontal: -4,
            vertical: -4,
          ),
          initiallyExpanded: true,
          shape: const Border(),
          // title: Text('Workplace', style: _cLabelStyle),
          title: Text(context.t.common.workplace, style: _cLabelStyle),
          tilePadding: EdgeInsetsDirectional.zero,
          childrenPadding: const EdgeInsetsDirectional.only(top: 12),
          children: [
            // Company Name
            TextFormField(
              controller: controller.wCompanyNameController,
              keyboardType: TextInputType.name,
              autofillHints: const [AutofillHints.name],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Company Name',
                labelText: context.t.form.anyField.label(
                  label: context.t.common.companyName,
                ),
                // hintText: 'Enter company name',
                hintText: context.t.form.anyField.hint(label: context.t.common.companyName).sentenceCase,
              ),
            ),
            const SizedBox.square(dimension: 20),

            // Address 1
            TextFormField(
              controller: controller.wCompanyAddress1Controller,
              keyboardType: TextInputType.streetAddress,
              autofillHints: const [AutofillHints.streetAddressLevel1],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Address 1',
                labelText: context.t.form.address1.label,
                // hintText: 'House number and street name',
                hintText: context.t.form.address1.hint.sentenceCase,
              ),
            ),
            const SizedBox.square(dimension: 20),

            // Address 2
            TextFormField(
              controller: controller.wCompanyAddress2Controller,
              keyboardType: TextInputType.streetAddress,
              autofillHints: const [AutofillHints.postalAddress],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Address 2',
                labelText: context.t.form.address2.label,
                // hintText: 'Apartment,suite,unit,etc',
                hintText: context.t.form.address2.hint.sentenceCase,
              ),
            ),
            const SizedBox.square(dimension: 20),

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
                  initialValue: controller.wSelectedCountry,
                  isExpanded: true,
                  items: [
                    ...data.map((country) {
                      return DropdownMenuItem(
                        value: country.name,
                        child: Text(country.name ?? ''),
                      );
                    }),
                  ],
                  onChanged: (v) => controller.wSelectedCountry = v,
                );
              },
              error: (err, _) => Text(err.toString()),
              loading: () => const CircularProgressIndicator(),
            ),
            const SizedBox.square(dimension: 20),

            // State
            TextFormField(
              controller: controller.wCompanyStateController,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Postal Code
                Expanded(
                  child: TextFormField(
                    controller: controller.wCompanyPostalCodeController,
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
                    controller: controller.wCompanyCityController,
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

            // Office Phone Number
            TextFormField(
              controller: controller.wCompanyOfficePhoneController,
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Office Phone Number',
                labelText: context.t.form.anyField.label(label: context.t.common.officePhoneNo),
                // hintText: 'Enter office phone number',
                hintText: context.t.form.anyField.hint(label: context.t.common.officePhoneNo).sentenceCase,
              ),
            ),
            const SizedBox.square(dimension: 20),

            // Office Mobile Number
            PhoneFormField(
              controller: controller.wCompanyOfficeMobileController,
              autofillHints: const [AutofillHints.telephoneNumber],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Office Mobile Number',
                labelText: context.t.form.anyField.label(
                  label: context.t.common.officeMobileNo,
                ),
                // hintText: 'Enter office mobile number',
                hintText: context.t.form.anyField.hint(label: context.t.common.officeMobileNo).sentenceCase,
              ),
              selectedCountry: controller.wCSelectedCountryCode,
              onCountrySelect: controller.wCSelectCountryCode,
            ),
            const SizedBox.square(dimension: 20),

            // Email
            TextFormField(
              controller: controller.wCompanyEmailController,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                // labelText: 'Email',
                labelText: context.t.form.email.label,
                // hintText: 'Enter email address',
                hintText: context.t.form.email.hint.sentenceCase,
              ),
              validator: (value) {
                if (value != null && value.isNotEmpty && !value.isEmail) {
                  return context.t.form.email.errors.invalid.sentenceCase;
                }

                return null;
              },
            ),
          ],
        ),
        const SizedBox.square(dimension: 8),

      ],
    );
  }
}
