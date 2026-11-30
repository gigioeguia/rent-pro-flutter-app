import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../i18n/strings.g.dart';
import '../../../../widgets/widgets.dart';
import '_tenant_profile_form_field_provider.dart';

class TenantProfileDocumentsSection extends ConsumerWidget {
  const TenantProfileDocumentsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(tenantProfileFormFieldProvider);
    final _theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // NID/Passport Id
        TextFormField(
          controller: controller.nidPassportIdController,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            // labelText: 'NID/Passport Id',
            labelText: context.t.form.anyField.label(label: context.t.common.nidPassportId),
            // hintText: 'Enter NID/Passport id number',
            hintText: context.t.form.anyField.hint(label: context.t.common.nidPassportId),
          ),
        ),
        const SizedBox.square(dimension: 8),

        // Upload NID/Passport
        ListTile(
          title: Text(context.t.common.uploadNidPassport),
          subtitle: Text(context.t.common.nidPassportUploadNote),
          subtitleTextStyle: _theme.textTheme.bodyMedium?.copyWith(
            color: _theme.colorScheme.secondary,
          ),
          contentPadding: EdgeInsets.zero,
        ),
        const SizedBox.square(dimension: 4),

        // NID/Passport Images
        SizedBox.fromSize(
          size: const Size.fromHeight(85),
          child: IDCardPreview.picker(
            images: controller.nidPassportImages,
            onSelectImage: controller.handleAddingNidPassportImage,
          ),
        ),

      ],
    );
  }
}
