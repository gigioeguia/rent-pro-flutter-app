import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories.dart';

part '_facility_amenity_repo_mixin.dart';

class PropertyRepository extends BaseRepository
    with FacilityRepoMixin, AmenityRepoMixin
    implements IPropertyRepository {
  PropertyRepository(super.repoClient) : super(putAuthHeader: true);

  //--------------------Get Properties--------------------//
  @override
  Future<PaginatedPropertyListModel> getProperties({
    int page = 1,
    String? search,
    int? status,
    String? sorting,
    int? categoryId,
    String? country,
    int? perPage,
    bool showRecommended = false,
    bool noPaging = false,
    bool availableForRent = false,
    String? type,
  }) async {
    try {
      final response = await dioClient.get(
        DAPIEndpoints.properties,
        queryParameters: {
          "page": page,
          "status": status,
          "search": search,
          "sorting": sorting,
          "category_id": categoryId,
          "country": country,
          "per_page": perPage,
          "show_recommendate": showRecommended ? 1 : null,
          "no_paginate": noPaging ? 1 : null,
          "available_rent": availableForRent ? 1 : null,
          "type": type,
        }..removeWhere((key, value) => value == null),
      );

      if (response.statusCode == HttpStatus.ok) {
        return PaginatedPropertyListModel.fromJson(
          response.data,
          (list) => PropertyModel.fromJson(list),
        );
      }
      throw Exception('Failed to get properties: ${response.statusCode}');
    } on DioException catch (e) {
      if (e.response?.statusCode == null || (e.response?.statusCode ?? 0) >= 500) {
        repoClient.crashReporter?.captureException(
          e,
          stackTrace: StackTrace.current,
          context: <String, Object?>{
            'repository': 'PropertyRepository',
            'method': 'getProperties',
          },
        );
      }
      final message = e.errorMessage(fallback: 'Failed to get properties');
      throw Exception(message);
    } catch (e, st) {
      repoClient.crashReporter?.captureException(
        e,
        stackTrace: st,
        context: <String, Object?>{
          'repository': 'PropertyRepository',
          'method': 'getProperties',
        },
      );
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Get Properties--------------------//

  //--------------------Get Property By Id--------------------//
  @override
  Future<PropertyResponseModel> getProperty(
    int id,
  ) async {
    try {
      final _response = await dioClient.get(DAPIEndpoints.property(id));

      final _model = PropertyResponseModel.fromJson(_response.data);
      return _model;
    } on DioException catch (e) {
      final _message = e.errorMessage(fallback: 'Failed to get property');
      throw Exception(_message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Get Property By Id--------------------//

  //--------------------Manage Property--------------------//
  @override
  Future<PropertyModel> manageProperty(PropertyModel data) async {
    try {
      final _formData = await Future.microtask(data.toJson().getTypedData);

      if (data.id != null) {
        _formData.fields.add(MapEntry("_method", 'put'));
      }

      final _response = await dioClient.post(
        data.id != null ? DAPIEndpoints.property(data.id!) : DAPIEndpoints.properties,
        options: DioOptions(contentType: DioHeaders.multipartFormDataContentType),
        data: _formData,
      );

      eventBus.fire<PropertyEvent>(PropertyEvent.modified);
      final _data = _response.data?['data'];
      return PropertyModel.fromJson(
        _data is Map<String, dynamic> ? _data : const <String, dynamic>{},
      );
    } on DioException catch (e) {
      throw Exception(
        e.errorMessage(fallback: 'Something went wrong, please try again.'),
      );
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Manage Property--------------------//

  //--------------------Delete Property--------------------//
  @override
  Future<String> deleteProperty(int id) async {
    try {
      final _response = await dioClient.delete(DAPIEndpoints.property(id));
      final _message = _response.data?['message'] as String? ?? 'Deleted successfully';
      eventBus.fire<PropertyEvent>(PropertyEvent.deleted);
      return _message;
    } on DioException catch (e) {
      final _errorMessage = e.errorMessage(fallback: 'Failed to delete property, please try again!');
      throw Exception(_errorMessage);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Delete Property--------------------//

  //--------------------Change Property Visibility--------------------//
  @override
  Future<String> changePropertyVisibility({
    required int id,
    required bool isPublished,
  }) async {
    try {
      final _response = await dioClient.post(
        DAPIEndpoints.propertyVisibility,
        data: {
          "property_id": id,
          "is_published": isPublished ? 1 : 0,
        },
      );

      eventBus.fire<PropertyEvent>(PropertyEvent.modified);
      return _response.data?['message'] ?? 'Updated successfully';
    } on DioException catch (e) {
      throw Exception(
        e.errorMessage(fallback: 'Failed to chnage status'),
      );
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Change Property Visibility--------------------//

  //--------------------Get House Type--------------------//
  @override
  Future<HouseTypeListModel> getHouseType() async {
    try {
      final _response = await dioClient.get(DAPIEndpoints.houseTypes);

      final _model = HouseTypeListModel.fromJson(_response.data);
      return _model;
    } on DioException catch (e) {
      throw Exception(
        e.errorMessage(fallback: 'Failed to get house types.'),
      );
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Get House Type--------------------//

  //--------------------Manage Review--------------------//
  @override
  Future<Either<String, PropertyReview>> manageReview({
    int? id,
    required int propertyId,
    required double rating,
    required String comment,
  }) async {
    try {
      final _data = DioFormData.fromMap({
        if (id != null) "_method": "put",
        "property_id": propertyId,
        "review": rating,
        "comment": comment,
      });

      final _response = await dioClient.post(
        id != null ? DAPIEndpoints.review(id) : DAPIEndpoints.reviews,
        data: _data,
      );

      eventBus.fire<PropertyEvent>(PropertyEvent.modified);
      final _rData = _response.data?['data'];
      return Either.success(
        PropertyReview.fromJson(
          _rData is Map<String, dynamic> ? _rData : const <String, dynamic>{},
        ),
      );
    } on DioException catch (e) {
      final message = e.errorMessage(fallback: 'Failed to post review');
      return Either.failure(message);
    } catch (e) {
      throw Either.failure('An unexpected error occurred: $e');
    }
  }
  //--------------------Manage Review--------------------//

  //--------------------Favorite List--------------------//
  @override
  Future<PaginatedFavoriteListModel> getFavorites({int page = 1}) async {
    try {
      final response = await dioClient.get(
        DAPIEndpoints.favorites,
        queryParameters: {"page": page},
      );

      return PaginatedFavoriteListModel.fromJson(
        response.data,
        (json) => FavoriteProperty.fromJson(json),
      );
    } on DioException catch (e) {
      final message = e.errorMessage(fallback: 'Failed to get favorites');
      throw Exception(message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Favorite List--------------------//

  //--------------------Manage Favorite--------------------//
  @override
  Future<String> createFavorite(int propertyId) async {
    try {
      final response = await dioClient.post(
        DAPIEndpoints.favorites,
        data: {'property_id': propertyId},
      );

      eventBus.fire<PropertyEvent>(PropertyEvent.modified);
      return response.data?["message"] ?? 'Property added to favorite list.';
    } on DioException catch (e) {
      final message = e.errorMessage(fallback: 'Failed to create favorite');
      throw Exception(message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
  //--------------------Manage Favorite--------------------//

  //--------------------Delete Favorite--------------------//
  @override
  Future<String> deleteFavorite(int favoriteId) async {
    try {
      final response = await dioClient.delete(
        DAPIEndpoints.favorite(favoriteId),
      );

      eventBus.fire<PropertyEvent>(PropertyEvent.modified);
      return response.data?['message'] ?? 'Removed successfully';
    } on DioException catch (e) {
      final message = e.errorMessage(fallback: 'Failed to remove favorite');
      throw Exception(message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  //--------------------Delete Favorite--------------------//
}

final propertyRepoProvider = Provider.autoDispose<PropertyRepository>(
  (ref) => PropertyRepository(ref.watch(httpDioClientProvider)),
);

final houseTypesProvider = FutureProvider(
  (ref) => Future.microtask(ref.read(propertyRepoProvider).getHouseType),
);

final getPropertyDetails = FutureProvider.autoDispose.family<PropertyResponseModel, int>(
  (ref, id) => Future.microtask(() => ref.read(propertyRepoProvider).getProperty(id)),
);

typedef PaginatedPropertyListModel = PaginatedListModel<PropertyModel>;
typedef PaginatedFavoriteListModel = PaginatedListModel<FavoriteProperty>;

enum PropertyEvent { modified, deleted }

enum PropertyFilters { country, category, type, sortBy }
