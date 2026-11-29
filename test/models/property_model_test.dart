import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Property models (P4-7)', () {
    // AddPropertyStepOneModel
    test('AddPropertyStepOneModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'type': 'rent',
        'category_id': 2,
      };

      final model = AddPropertyStepOneModel.fromJson(json);

      expect(model.propertyType?.name, 'rent');
      expect(model.categoryId, 2);
    });

    test('AddPropertyStepOneModel.fromJson empty map does not throw', () {
      expect(() => AddPropertyStepOneModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('AddPropertyStepOneModel.toJson serializes', () {
      final model = AddPropertyStepOneModel(categoryId: 2);
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // AddPropertyStepTwoModel
    test('AddPropertyStepTwoModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'property_info': <String, dynamic>{
            'property_title': 'Title',
            'property_description': 'Desc',
          },
          'floorplan_image': null,
        },
        'address_info': <String, dynamic>{
          'address': 'Addr',
          'country': 'Country',
          'state': 'State',
          'city': 'City',
          'postcode': '12345',
        },
        'rent_info': <String, dynamic>{'completion_year': 2024},
      };

      final model = AddPropertyStepTwoModel.fromJson(json);

      expect(model.adTitle, 'Title');
      expect(model.address, 'Addr');
    });

    test('AddPropertyStepTwoModel.fromJson empty map does not throw', () {
      expect(() => AddPropertyStepTwoModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('AddPropertyStepTwoModel.toJson serializes', () {
      final model = AddPropertyStepTwoModel(adTitle: 'Title');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // HousePropertyStepThreeModel
    test('HousePropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'house_type_id': 5,
        'house_type': <String, dynamic>{'name': 'House'},
        'property_detail': <String, dynamic>{
          'furnishing': 'Furnished',
          'parking_lot': '2',
          'property_info': <String, dynamic>{
            'property_size': '100',
            'lot_number': 'L1',
          },
          'facilities': <int>[1],
          'amenities': <int>[2],
          'tenant_preference': <String>['family'],
        },
        'room_info': <String, dynamic>{
          'bedroom': '3',
          'bathroom': '2',
          'kitchen': '1',
          'balcony': '1',
          'condition': 'New',
        },
      };

      final model = HousePropertyStepThreeModel.fromJson(json);

      expect(model.houseType, 5);
      expect(model.furnishings, 'Furnished');
    });

    test('HousePropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => HousePropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('HousePropertyStepThreeModel.toJson serializes', () {
      final model = HousePropertyStepThreeModel(houseType: 5);
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // ApartmentPropertyStepThreeModel
    test('ApartmentPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'building_name': 'Tower A',
        'property_detail': <String, dynamic>{
          'furnishing': 'Furnished',
          'residential_type': 'Residential',
          'parking_lot': '1',
          'property_info': <String, dynamic>{
            'unit_number': '101',
            'property_size': '80',
            'lot_number': 'L2',
          },
          'facilities': <int>[1],
          'amenities': <int>[2],
          'tenant_preference': <String>['single'],
        },
        'room_info': <String, dynamic>{
          'floor_rang': '5',
          'bedroom': '2',
          'bathroom': '1',
          'kitchen': '1',
          'balcony': '1',
          'condition': 'Good',
        },
      };

      final model = ApartmentPropertyStepThreeModel.fromJson(json);

      expect(model.buildingName, 'Tower A');
      expect(model.furnishings, 'Furnished');
    });

    test('ApartmentPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => ApartmentPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('ApartmentPropertyStepThreeModel.toJson serializes', () {
      final model = ApartmentPropertyStepThreeModel(buildingName: 'Tower A');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // CommercialPropertyStepThreeModel
    test('CommercialPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'property_type': 'Office',
          'parking_lot': '3',
          'property_info': <String, dynamic>{
            'property_size': '200',
            'unit_number': 'U1',
            'lot_number': 'L3',
          },
          'facilities': <int>[1],
          'amenities': <int>[2],
          'tenant_preference': <String>['any'],
        },
        'room_info': <String, dynamic>{'condition': 'New'},
      };

      final model = CommercialPropertyStepThreeModel.fromJson(json);

      expect(model.propertyType, 'Office');
      expect(model.parkingLot, '3');
    });

    test('CommercialPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => CommercialPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('CommercialPropertyStepThreeModel.toJson serializes', () {
      final model = CommercialPropertyStepThreeModel(propertyType: 'Office');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // LandPropertyStepThreeModel
    test('LandPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'property_type': 'Residential',
          'amenities': <int>[1],
          'tenant_preference': <String>['any'],
          'property_info': <String, dynamic>{
            'land_size': '500',
            'lot_number': 'L4',
          },
        },
      };

      final model = LandPropertyStepThreeModel.fromJson(json);

      expect(model.propertyType, 'Residential');
      expect(model.propertySize, '500');
    });

    test('LandPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => LandPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('LandPropertyStepThreeModel.toJson serializes', () {
      final model = LandPropertyStepThreeModel(propertyType: 'Residential');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // RoomPropertyStepThreeModel
    test('RoomPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'residential_type': 'Shared',
          'furnishing': 'Furnished',
          'parking_lot': '0',
          'facilities': <int>[1],
          'amenities': <int>[2],
          'tenant_preference': <String>['student'],
        },
        'room_info': <String, dynamic>{
          'condition': 'Good',
          'room_size': '20',
        },
      };

      final model = RoomPropertyStepThreeModel.fromJson(json);

      expect(model.residentialType, 'Shared');
      expect(model.propertySize, '20');
    });

    test('RoomPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => RoomPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RoomPropertyStepThreeModel.toJson serializes', () {
      final model = RoomPropertyStepThreeModel(residentialType: 'Shared');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // UnitOrFlatPropertyDetails
    test('UnitOrFlatPropertyDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'is_booked': 0,
        'unit_name': 'Unit 1',
        'floor_range': '2',
        'bedroom': '2',
        'bathroom': '1',
        'kitchen': '1',
        'balcony': '1',
        'parking_lot': '1',
        'unit_size': '60',
        'condition': 'New',
        'facilities': <int>[1],
        'amenities': <int>[2],
        'tenant_preference': <String>['family'],
        'description': 'Desc',
        'images': <String>['img.jpg'],
      };

      final model = UnitOrFlatPropertyDetails.fromJson(json);

      expect(model.id, 1);
      expect(model.unitNumber, 'Unit 1');
    });

    test('UnitOrFlatPropertyDetails.fromJson empty map does not throw', () {
      expect(() => UnitOrFlatPropertyDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UnitOrFlatPropertyDetails.toJson serializes', () {
      final model = UnitOrFlatPropertyDetails(id: 1);
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // UnitOrFlatPropertyStepThreeModel
    test('UnitOrFlatPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'units': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'unit_name': 'Unit 1'},
        ],
      };

      final model = UnitOrFlatPropertyStepThreeModel.fromJson(json);

      expect(model.units, hasLength(1));
      expect(model.apiUnitIds, <int>[1]);
    });

    test('UnitOrFlatPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => UnitOrFlatPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UnitOrFlatPropertyStepThreeModel.toJson serializes', () {
      final model = UnitOrFlatPropertyStepThreeModel();
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // BungalowPropertyStepThreeModel
    test('BungalowPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'property_type': 'Bungalow',
          'parking_lot': '2',
          'property_info': <String, dynamic>{'property_size': '150'},
          'facilities': <int>[1],
          'amenities': <int>[2],
          'tenant_preference': <String>['family'],
        },
        'room_info': <String, dynamic>{
          'bedroom': '4',
          'bathroom': '3',
          'condition': 'New',
        },
      };

      final model = BungalowPropertyStepThreeModel.fromJson(json);

      expect(model.propertyType, 'Bungalow');
      expect(model.propertySize, '150');
    });

    test('BungalowPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => BungalowPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('BungalowPropertyStepThreeModel.toJson serializes', () {
      final model = BungalowPropertyStepThreeModel(propertyType: 'Bungalow');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // PlotPropertyStepThreeModel
    test('PlotPropertyStepThreeModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'property_type': 'Plot',
          'amenities': <int>[1],
          'tenant_preference': <String>['any'],
          'property_info': <String, dynamic>{
            'land_size': '300',
            'lot_number': 'L5',
          },
        },
      };

      final model = PlotPropertyStepThreeModel.fromJson(json);

      expect(model.propertyType, 'Plot');
      expect(model.propertySize, '300');
    });

    test('PlotPropertyStepThreeModel.fromJson empty map does not throw', () {
      expect(() => PlotPropertyStepThreeModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('PlotPropertyStepThreeModel.toJson serializes', () {
      final model = PlotPropertyStepThreeModel(propertyType: 'Plot');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // AddPropertyStepFourModel
    test('AddPropertyStepFourModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'monthly_rent': 1000,
        'sale_amount': 0,
        'security_deposit': 500,
        'utility_deposit': 100,
        'late_fee': 10,
        'late_fee_after_days': 5,
        'rent_info': <String, dynamic>{
          'monthly_rent': 1000,
          'security_deposit_unit': 'month',
          'security_deposit_value': '1',
          'min_rental_unit': 'month',
          'min_rental_value': '6',
        },
      };

      final model = AddPropertyStepFourModel.fromJson(json);

      expect(model.rentAmount, 1000);
      expect(model.securityDeposit, 500);
    });

    test('AddPropertyStepFourModel.fromJson empty map does not throw', () {
      expect(() => AddPropertyStepFourModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('AddPropertyStepFourModel.toJson serializes', () {
      final model = AddPropertyStepFourModel(rentAmount: 1000);
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // UnitRentPricingStepModel
    test('UnitRentPricingStepModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'monthly_rent': 100,
        'sale_amount': 200,
        'security_deposit': 50,
        'security_deposit_unit': 'month',
        'security_deposit_value': '1',
        'utility_deposit': 10,
        'late_fee': 5,
        'late_fee_after_days': 2,
        'min_rental_unit': 'month',
        'min_rental_value': '3',
      };

      final model = UnitRentPricingStepModel.fromJson(json);

      expect(model.id, 1);
      expect(model.rentAmount, 100);
    });

    test('UnitRentPricingStepModel.fromJson empty map does not throw', () {
      expect(() => UnitRentPricingStepModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UnitRentPricingStepModel.toJson serializes', () {
      final model = UnitRentPricingStepModel(id: 1);
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // UnitOrFlatRentPricing
    test('UnitOrFlatRentPricing.fromJson happy path', () {
      final json = <String, dynamic>{
        'units': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'monthly_rent': 100},
        ],
      };

      final model = UnitOrFlatRentPricing.fromJson(json);

      expect(model.rentPricingData, hasLength(1));
      expect(model.apiUnitIds, <int>[1]);
    });

    test('UnitOrFlatRentPricing.fromJson empty map does not throw', () {
      expect(() => UnitOrFlatRentPricing.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UnitOrFlatRentPricing.toJson serializes', () {
      final model = UnitOrFlatRentPricing();
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // AddPropertyStepFiveModel
    test('AddPropertyStepFiveModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'property_detail': <String, dynamic>{
          'full_name': 'John Doe',
          'email': 'john@example.com',
        },
      };

      final model = AddPropertyStepFiveModel.fromJson(json);

      expect(model.fullName, 'John Doe');
      expect(model.emailAddress, 'john@example.com');
    });

    test('AddPropertyStepFiveModel.fromJson empty map does not throw', () {
      expect(() => AddPropertyStepFiveModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('AddPropertyStepFiveModel.toJson serializes', () {
      final model = AddPropertyStepFiveModel(fullName: 'John Doe');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // PropertyResponseModel
    test('PropertyResponseModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{
          'property': <String, dynamic>{'id': 1, 'status': 1},
          'reviews': <Map<String, dynamic>>[
            <String, dynamic>{'id': 1, 'property_id': 2, 'review': 5, 'comment': 'c'},
          ],
          'can_review': true,
          'ratings': <String, dynamic>{'total': 10, 'average': 4.5},
        },
      };

      final model = PropertyResponseModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.property?.id, 1);
    });

    test('PropertyResponseModel.fromJson empty map does not throw', () {
      expect(() => PropertyResponseModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    // PropertyModel
    test('PropertyModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'status': 1,
        'puid': 'P1',
        'category_id': 2,
        'house_type': <String, dynamic>{'id': 1, 'name': 'HT'},
      };

      final model = PropertyModel.fromJson(json);

      expect(model.id, 1);
      expect(model.puid, 'P1');
    });

    test('PropertyModel.fromJson empty map does not throw', () {
      expect(() => PropertyModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('PropertyModel.toJson serializes', () {
      final model = PropertyModel(id: 1);
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // PropertyReview
    test('PropertyReview.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'property_id': 2,
        'tenant_id': 3,
        'review': 4.5,
        'comment': 'Nice',
        'status': 1,
        'created_at': '2024-01-01T00:00:00.000Z',
        'updated_at': '2024-01-02T00:00:00.000Z',
      };

      final model = PropertyReview.fromJson(json);

      expect(model.id, 1);
      expect(model.review, 4.5);
    });

    test('PropertyReview.fromJson empty map does not throw', () {
      expect(() => PropertyReview.fromJson(<String, dynamic>{}), returnsNormally);
    });

    // FavoriteProperty
    test('FavoriteProperty.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'property_id': 2,
        'tenant_id': 3,
        'status': 1,
        'created_at': '2024-01-01T00:00:00.000Z',
        'updated_at': '2024-01-02T00:00:00.000Z',
        'property': <String, dynamic>{'id': 5},
      };

      final model = FavoriteProperty.fromJson(json);

      expect(model.id, 1);
      expect(model.propertyId, 2);
    });

    test('FavoriteProperty.fromJson empty map does not throw', () {
      expect(() => FavoriteProperty.fromJson(<String, dynamic>{}), returnsNormally);
    });

    // FacilityAmenity
    test('FacilityAmenity.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'name': 'Amenity',
        'status': 1,
      };

      final model = FacilityAmenity.fromJson(json);

      expect(model.id, 1);
      expect(model.name, 'Amenity');
    });

    test('FacilityAmenity.fromJson empty map does not throw', () {
      expect(() => FacilityAmenity.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('FacilityAmenity.toJson serializes', () {
      final model = FacilityAmenity(name: 'Amenity');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // HouseTypeListModel
    test('HouseTypeListModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'name': 'House'},
        ],
      };

      final model = HouseTypeListModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('HouseTypeListModel.fromJson empty map does not throw', () {
      expect(() => HouseTypeListModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('HouseTypeListModel.toJson serializes', () {
      final model = HouseTypeListModel(message: 'ok');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });
  });
}
