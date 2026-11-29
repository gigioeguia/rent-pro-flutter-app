import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/landlord/landlord_manage_profile/landlord_manage_profile.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 profile landlord provider', () {
    Dio makeDio({bool success = true}) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (success) {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 1, 'name': 'User', 'email': 'a@b.com'}},
            statusCode: 200,
          ));
        } else {
          handler.reject(DioException(
            requestOptions: options,
            response: Response(requestOptions: options, data: <String, dynamic>{'message': 'error'}, statusCode: 400),
            type: DioExceptionType.badResponse,
          ));
        }
      }));
      return dio;
    }

    Future<LandlordManageProfileNotifier> makeNotifier({bool success = true}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final container = makeContainer(client: client);
      addTearDown(container.dispose);
      container.read(userRepositoryProvider);
      final repo = container.read(userRepositoryProvider.notifier);
      return LandlordManageProfileNotifier(repo);
    }

    test('T1 handleUpdateProfile success returns Right', () async {
      final notifier = await makeNotifier(success: true);
      notifier.fullNameController.text = 'John';
      notifier.emailController.text = 'a@b.com';

      final result = await notifier.handleUpdateProfile();

      expect(result.isSuccess, isTrue);
    });

    test('T2 handleUpdateProfile failure returns Left', () async {
      final notifier = await makeNotifier(success: false);
      notifier.fullNameController.text = 'John';
      notifier.emailController.text = 'a@b.com';

      final result = await notifier.handleUpdateProfile();

      expect(result.isFailure, isTrue);
    });
  });
}
