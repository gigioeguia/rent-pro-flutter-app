import '_property_step_one_model.dart';

//-----------------Add Property Step Three-----------------//
abstract class AddPropertyStepThreeModel extends AddPropertyStepModelBase {
  AddPropertyStepThreeModel({
    this.houseType,
    this.houseTypeName,
    this.furnishings,
    this.bedrooms,
    this.bathrooms,
    this.kitchens,
    this.balcony,
    this.propertySize,
    this.condition,
    this.parkingLot,
    this.lotNumber,
    this.facilities,
    this.amenities,
    this.buildingName,
    this.residentialType,
    this.floorRange,
    this.unitNumber,
    this.propertyType,
    this.tenantPreference,
  });

  final int? houseType;
  final String? houseTypeName;
  final String? furnishings;
  final String? bedrooms;
  final String? bathrooms;
  final String? kitchens;
  final String? balcony;
  final String? propertySize;
  final String? condition;
  final String? parkingLot;
  final String? lotNumber;
  final List<int>? facilities;
  final List<int>? amenities;
  final String? buildingName;
  final String? residentialType;
  final String? floorRange;
  final String? unitNumber;
  final String? propertyType;
  final List<String>? tenantPreference;
}

