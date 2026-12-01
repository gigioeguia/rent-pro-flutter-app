import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories.dart';

class ApplicationRepository implements IApplicationRepository {
  ApplicationRepository(this._httpClient);

  final HTTPDioClient _httpClient;
  late final dioClient = _httpClient.restClient;

  //--------------------------Get Application List--------------------------//
  @override
  Future<PaginatedApplicationListModel> getApplicationList({
    int page = 1,
    String? search,
    int? status,
  }) async {
    try {
      final _response = await dioClient.get(
        DAPIEndpoints.applications,
        options: DioOptions(headers: _httpClient.getAuthHeader),
        queryParameters: {
          "page": page,
          "search": search,
          "status": status,
        },
      );

      if (_response.statusCode == HttpStatus.ok) {
        return PaginatedApplicationListModel.fromJson(
          _response.data,
          (json) => Application.fromJson(json),
        );
      }

      throw Exception(
        'Failed to get application list, please try again.\nstatusCode:${_response.statusCode}',
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == null || (e.response?.statusCode ?? 0) >= 500) {
        _httpClient.crashReporter?.captureException(
          e,
          stackTrace: StackTrace.current,
          context: <String, Object?>{
            'repository': 'ApplicationRepository',
            'method': 'getApplicationList',
          },
        );
      }
      throw Exception(
        e.errorMessage(fallback: 'Failed to get application list'),
      );
    } catch (e, st) {
      _httpClient.crashReporter?.captureException(
        e,
        stackTrace: st,
        context: <String, Object?>{
          'repository': 'ApplicationRepository',
          'method': 'getApplicationList',
        },
      );
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------------Get Application List--------------------------//

  //--------------------------Get Application Details--------------------------//
  @override
  Future<ApplicationDetailsModel> getApplicationDetails(int id) async {
    try {
      final _response = await dioClient.get(
        DAPIEndpoints.application(id),
        options: DioOptions(headers: _httpClient.getAuthHeader),
      );

      if (_response.statusCode == HttpStatus.ok) {
        final _model = ApplicationDetailsModel.fromJson(_response.data);
        return _model;
      }

      throw Exception(
        'Failed to get application details: ${_response.statusCode}',
      );
    } on DioException catch (e) {
      throw Exception(
        e.errorMessage(fallback: 'Failed to get application'),
      );
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------------Get Application Details--------------------------//

  //--------------------------Manage Application--------------------------//
  @override
  Future<ApplicationDetailsModel> manageApplication(Application data) async {
    final _formData = await Future.microtask(data.toRequest().getTypedData);

    if (data.id != null) {
      _formData.fields.add(MapEntry("_method", 'put'));
    }

    try {
      final _response = await dioClient.post(
        data.id != null ? DAPIEndpoints.application(data.id!) : DAPIEndpoints.applications,
        options: DioOptions(headers: _httpClient.getAuthHeader),
        data: _formData,
      );

      final _application = ApplicationDetailsModel.fromJson(_response.data);
      gEventListener.fire<ApplicationEvent>(ApplicationEvent.modified);
      return _application;
    } on DioException catch (e) {
      throw Exception(e.errorMessage(fallback: 'Something went wrong, please try again'));
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------------Manage Application--------------------------//

  //--------------------------Process Application--------------------------//
  @override
  Future<Either<String, ApplicationDetailsModel>> processApplication(
    int id,
    File agreementFile,
  ) async {
    try {
      final _data = DioFormData()
        ..files.add(
          MapEntry(
            'landlord_agreement',
            await MultipartFile.fromFile(agreementFile.path),
          ),
        );

      final _response = await dioClient.post(
        DAPIEndpoints.processApplication(id),
        options: DioOptions(headers: _httpClient.getAuthHeader),
        data: _data,
      );

      if (_response.statusCode == HttpStatus.ok) {
        final _model = ApplicationDetailsModel.fromJson(_response.data);
        gEventListener.fire<ApplicationEvent>(ApplicationEvent.modified);
        return Either.success(_model);
      }

      return Either.failure(
        'Failed to process application: ${_response.statusCode}',
      );
    } on DioException catch (e) {
      return Either.failure(
        e.errorMessage(fallback: 'Failed to process application'),
      );
    } catch (e) {
      return Either.failure('An unexpected error occurred: $e');
    }
  }
  //--------------------------Process Application--------------------------//

  //-----------------------Sign Application (Tenant)-----------------------//
  @override
  Future<Either<String, ApplicationDetailsModel>> signApplication(
    int id,
    File agreementFile,
  ) async {
    try {
      final _data = DioFormData()
        ..files.add(
          MapEntry(
            'tenant_agreement',
            await MultipartFile.fromFile(agreementFile.path),
          ),
        );

      final _response = await dioClient.post(
        DAPIEndpoints.signApplication(id),
        options: DioOptions(headers: _httpClient.getAuthHeader),
        data: _data,
      );

      if (_response.statusCode == HttpStatus.ok) {
        final _model = ApplicationDetailsModel.fromJson(_response.data);
        gEventListener.fire<ApplicationEvent>(ApplicationEvent.modified);
        return Either.success(_model);
      }

      return Either.failure(
        'Failed to sign application: ${_response.statusCode}',
      );
    } on DioException catch (e) {
      return Either.failure(
        e.errorMessage(fallback: 'Failed to sign application'),
      );
    } catch (e) {
      return Either.failure('An unexpected error occurred: $e');
    }
  }
  //-----------------------Sign Application (Tenant)-----------------------//

  //--------------------------Reject Application--------------------------//
  @override
  Future<Either<String, ApplicationDetailsModel>> rejectApplication(
    int id, {
    required String reason,
  }) async {
    try {
      final _response = await dioClient.post(
        DAPIEndpoints.rejectApplication(id),
        options: DioOptions(headers: _httpClient.getAuthHeader),
        data: DioFormData.fromMap({"rejected_cause": reason}),
      );

      if (_response.statusCode == HttpStatus.ok) {
        final _model = ApplicationDetailsModel.fromJson(_response.data);
        gEventListener.fire<ApplicationEvent>(ApplicationEvent.modified);
        return Either.success(_model);
      }

      return Either.failure(
        'Failed to reject application: ${_response.statusCode}',
      );
    } on DioException catch (e) {
      return Either.failure(
        e.errorMessage(fallback: 'Failed to reject application'),
      );
    } catch (e) {
      return Either.failure('An unexpected error occurred: $e');
    }
  }
  //--------------------------Reject Application--------------------------//

  //--------------------------Complete Application--------------------------//
  @override
  Future<Either<String, ApplicationDetailsModel>> approveApplication(
    int id,
  ) async {
    try {
      final _response = await dioClient.post(
        DAPIEndpoints.approveApplication(id),
        options: DioOptions(headers: _httpClient.getAuthHeader),
      );

      if (_response.statusCode == HttpStatus.ok) {
        final _model = ApplicationDetailsModel.fromJson(_response.data);
        gEventListener.fire<ApplicationEvent>(ApplicationEvent.modified);
        return Either.success(_model);
      }

      return Either.failure(
        'Failed to approve application: ${_response.statusCode}',
      );
    } on DioException catch (e) {
      return Either.failure(
        e.errorMessage(fallback: 'Failed to approve application'),
      );
    } catch (e) {
      return Either.failure('An unexpected error occurred: $e');
    }
  }

  //--------------------------Complete Application--------------------------//
}

final applicationRepoProvider = Provider.autoDispose<ApplicationRepository>(
  (ref) => ApplicationRepository(ref.watch(httpDioClientProvider)),
);

final applicationDetailsProvider = FutureProvider.autoDispose.family<ApplicationDetailsModel, int>(
  (ref, id) => Future.microtask(
    () => ref.watch(applicationRepoProvider).getApplicationDetails(id),
  ),
);

typedef PaginatedApplicationListModel = PaginatedListModel<Application>;

enum ApplicationEvent { modified }
