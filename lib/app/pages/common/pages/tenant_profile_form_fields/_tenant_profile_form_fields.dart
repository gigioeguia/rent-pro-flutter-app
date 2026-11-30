import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '_tenant_profile_basic_section.dart';
import '_tenant_profile_contact_section.dart';
import '_tenant_profile_employment_section.dart';
import '_tenant_profile_vehicles_section.dart';
import '_tenant_profile_documents_section.dart';

export '_tenant_profile_form_field_provider.dart';

class TenantProfileFormFields extends ConsumerWidget {
  const TenantProfileFormFields({
    super.key,
    this.isLandlord = false,
    this.isEditing = false,
  });
  final bool isLandlord;
  final bool isEditing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TenantProfileBasicSection(
          isLandlord: isLandlord,
          isEditing: isEditing,
        ),
        TenantProfileContactSection(),
        TenantProfileEmploymentSection(),
        TenantProfileVehiclesSection(),
        TenantProfileDocumentsSection(),
      ],
    );
  }
}
