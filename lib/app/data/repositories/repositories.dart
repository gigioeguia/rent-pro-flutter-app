import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/services.dart' show GlobalEventListener, HTTPDioClient, gEventListener, httpDioClientProvider;

export 'dart:io';
export 'package:fdevs_fitkit/fdevs_fitkit.dart' show Either;
export '../../core/core.dart' show DAPIEndpoints, DAppSPrefsKeys, httpErrorMessage, DioExceptionMessageX;
export '../../services/services.dart';

export 'application/_application_repository.dart';
export 'common/_common_repository.dart';
export 'contracts/_repository_contracts.dart';
export 'landlord/landlord_repositories.dart';
export 'maintenance/_maintenance_repository.dart';
export 'my_rent/_my_rent_repository.dart';
export 'payments/_payments_repository.dart';
export 'property/property_repository.dart';
export 'user_repository/user_repository.dart';

abstract class BaseRepository {
  final Ref ref;
  final HTTPDioClient repoClient;
  final GlobalEventListener eventBus;
  late final dioClient = repoClient.restClient;

  BaseRepository(this.ref, {bool putAuthHeader = false})
    : eventBus = gEventListener,
      repoClient = ref.read(httpDioClientProvider) {
    if (putAuthHeader) {
      dioClient.options.headers.addAll(repoClient.getAuthHeader);
    }
  }
}
