import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';
import 'package:rent_pro_own/app/data/models/models.dart' as model;
import 'package:rent_pro_own/app/pages/landlord/landlord_rent_invitation/landlord_rent_invitation_details/landlord_rent_invitation_details_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 rent invitation approval widget', () {
    testWidgets('T1 canApprove true when processing, paid and tenant agreement', (tester) async {
      final container = await pumpApp(tester, const Text('approval'));
      addTearDown(container.dispose);

      final data = model.RentDetails(
        tenantAgreement: DynamicFileType(remote: 'agreements/tenant.pdf'),
      );

      expect(
        LandlordRentInvitationApproval.canApprove(
          data,
          MyRentStatus.processing,
          PaymentStatus.paid,
        ),
        isTrue,
      );
    });

    testWidgets('T2 canApprove false without tenant agreement', (tester) async {
      final container = await pumpApp(tester, const Text('approval'));
      addTearDown(container.dispose);

      final data = model.RentDetails();

      expect(
        LandlordRentInvitationApproval.canApprove(
          data,
          MyRentStatus.processing,
          PaymentStatus.paid,
        ),
        isFalse,
      );
    });
  });
}
