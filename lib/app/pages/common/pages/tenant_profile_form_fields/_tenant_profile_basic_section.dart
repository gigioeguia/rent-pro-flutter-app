import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recase/recase.dart';

import '../../../../../i18n/strings.g.dart';
import '../../../../core/core.dart';
import '../../../../widgets/widgets.dart';
import '_tenant_profile_form_field_provider.dart';

class TenantProfileBasicSection extends ConsumerWidget {
  const TenantProfileBasicSection({
    super.key,
    this.isLandlord = false,
    this.isEditing = false,
  });

  final bool isLandlord;
  final bool isEditing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(tenantProfileFormFieldProvider);
    final _theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tenant Type
        Text(
          // 'Types of Tenant*',
          "${context.t.common.typeOfTenant}*",
          style: _theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox.square(dimension: 16),
        Row(
          children: List.generate(
            TenantProfileType.values.length,
            (index) {
              final _type = TenantProfileType.values[index];
              final _isSelected = controller.tenantType == _type;
              final _color = _isSelected ? null : _theme.colorScheme.secondary;
              return Text.rich(
                TextSpan(
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: SizedBox.fromSize(
                        size: Size.square(20.fH),
                        child: Checkbox(
                          value: _isSelected,
                          onChanged: (_) => controller.handleTenantType(_type),
                          visualDensity: const VisualDensity(
                            horizontal: -4,
                            vertical: -4,
                          ),
                          side: _isSelected ? null : BorderSide(color: _color!),
                        ),
                      ).fMarginOnly(right: 8),
                    ),
                    TextSpan(
                      text: _type.label(context),
                      recognizer: TapGestureRecognizer()..onTap = () => controller.handleTenantType(_type),
                    ),
                  ],
                ),
                style: _theme.textTheme.bodyMedium?.copyWith(
                  color: _color,
                ),
              ).fMarginOnly(right: index == 0 ? 24 : 0);
            },
          ),
        ),
        const SizedBox.square(dimension: 16),

        // Tenant Image
        ImageFormField(
          initialValue: controller.avatarImage,
          decoration: ImageFieldDecoration(
            // labelText: 'Tenant Image (Optional)',
            labelText: context.t.common.tenantImageOp,
          ),
          previewSize: const Size.square(72),
          onSelectImage: (value) => controller.handleAvatarImage(value.local),
        ),
        const SizedBox.square(dimension: 16),

        // Full Name
        TextFormField(
          controller: controller.fullNameController,
          keyboardType: TextInputType.name,
          autofillHints: const [AutofillHints.name],
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            // labelText: 'Full Name',
            labelText: context.t.form.fullName.label,
            // hintText: 'Enter full name',
            hintText: context.t.form.fullName.hint.sentenceCase,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              // return 'Please enter your name';
              return context.t.form.fullName.errors.required.sentenceCase;
            }
            return null;
          },
        ),
        const SizedBox.square(dimension: 20),

        // Email
        TextFormField(
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            enabled: isLandlord && !isEditing,
            // labelText: 'Email',
            labelText: context.t.form.email.label,
            // hintText: 'Enter your email',
            hintText: context.t.form.email.hint.sentenceCase,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              // return 'Please enter your email address';
              return context.t.form.email.errors.required.sentenceCase;
            }
            if (!value.isEmail) {
              // return '⦸ Invalid Email, Please Try Again';
              return context.t.form.email.errors.invalid.sentenceCase;
            }
            return null;
          },
        ),
        const SizedBox.square(dimension: 20),

        if (isLandlord && !isEditing) ...[
          TextFormField(
            controller: controller.passwordController,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.visiblePassword,
            obscureText: controller.obscurePassword,
            decoration: InputDecoration(
              // labelText: 'Password',
              labelText: context.t.form.password.label,
              // hintText: '* * * * * * * *',
              hintText: context.t.form.password.hint,
              suffixIcon: IconButton(
                onPressed: controller.toggleObscure,
                color: _theme.colorScheme.outline,
                icon: Icon(
                  controller.obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                // return 'Please enter your password.';
                return context.t.form.password.errors.required.sentenceCase;
              }

              if (value.length < 6) {
                // return 'Password must be at least 6 characters!';
                return context.t.form.password.errors.minLength(count: 6).sentenceCase;
              }

              return null;
            },
          ),
          const SizedBox.square(dimension: 16),
        ],

        // Mobile Number
        PhoneFormField(
          controller: controller.mobileNumberController,
          autofillHints: const [AutofillHints.telephoneNumber],
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            // labelText: 'Mobile Number',
            labelText: context.t.form.mobileNumber.label,
            // hintText: '(+60) 555-0123',
            hintText: context.t.form.mobileNumber.hint,
          ),
          selectedCountry: controller.selectedCountryCode,
          onCountrySelect: controller.selectCountryCode,
          validator: (value) {
            if (value == null || value.isEmpty) {
              // return 'Please enter your mobile number';
              return context.t.form.mobileNumber.errors.required.sentenceCase;
            }

            return null;
          },
        ),
        const SizedBox.square(dimension: 20),

        // Address 1
        TextFormField(
          controller: controller.address1Controller,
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
          controller: controller.address2Controller,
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

      ],
    );
  }
}
