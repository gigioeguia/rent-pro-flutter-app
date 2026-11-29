import '../../../core/core.dart';
import '_property_step_three_base_model.dart';

// Unit / Flat Model
class UnitOrFlatPropertyDetails extends AddPropertyStepThreeModel {
  UnitOrFlatPropertyDetails({
    this.id,
    this.status,
    super.unitNumber,
    super.floorRange,
    super.bedrooms,
    super.bathrooms,
    super.kitchens,
    super.balcony,
    super.parkingLot,
    super.propertySize,
    super.condition,
    super.facilities,
    super.amenities,
    this.description,
    this.images,
    this.apiImages,
    super.tenantPreference,
  });
  final int? id;
  final int? status;
  final String? description;
  final List<DynamicFileType>? images;
  final List<String>? apiImages;

  bool get isAvailable => status == 0;

  @override
  UnitOrFlatPropertyDetails copyWith({
    int? id,
    int? status,
    String? unitNumber,
    String? floorRange,
    String? bedrooms,
    String? bathrooms,
    String? kitchens,
    String? balcony,
    String? parkingLot,
    String? propertySize,
    String? condition,
    List<int>? facilities,
    List<int>? amenities,
    String? description,
    List<DynamicFileType>? images,
    List<String>? tenantPreference,
  }) {
    return UnitOrFlatPropertyDetails(
      id: id ?? this.id,
      status: status ?? this.status,
      unitNumber: unitNumber ?? this.unitNumber,
      floorRange: floorRange ?? this.floorRange,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      kitchens: kitchens ?? this.kitchens,
      balcony: balcony ?? this.balcony,
      parkingLot: parkingLot ?? this.parkingLot,
      propertySize: propertySize ?? this.propertySize,
      condition: condition ?? this.condition,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      description: description ?? this.description,
      images: images ?? this.images,
      apiImages: apiImages,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory UnitOrFlatPropertyDetails.fromJson(Map<String, dynamic> json) {
    return UnitOrFlatPropertyDetails(
      id: json["id"],
      status: json["is_booked"],
      unitNumber: json["unit_name"],
      floorRange: json["floor_range"],
      bedrooms: json["bedroom"],
      bathrooms: json["bathroom"],
      kitchens: json["kitchen"],
      balcony: json["balcony"],
      parkingLot: json["parking_lot"],
      propertySize: json["unit_size"],
      condition: json["condition"],
      facilities: json["facilities"] == null ? null : List<int>.from(json["facilities"].map((x) => x)),
      amenities: json["amenities"] == null ? null : List<int>.from(json["amenities"].map((x) => x)),
      tenantPreference: json["tenant_preference"] == null
          ? null
          : List<String>.from(json["tenant_preference"].map((x) => x)),
      description: json["description"],
      images: json["images"] == null
          ? null
          : List<DynamicFileType>.from(json["images"].map((x) => DynamicFileType(remote: x))),
      apiImages: json["images"] == null ? null : List<String>.from(json["images"].map((x) => x)),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {};
  }

  @override
  bool operator ==(Object other) {
    return other is UnitOrFlatPropertyDetails && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class UnitOrFlatPropertyStepThreeModel extends AddPropertyStepThreeModel {
  UnitOrFlatPropertyStepThreeModel({
    this.units,
    this.apiUnitIds,
  });
  final List<UnitOrFlatPropertyDetails>? units;
  final List<int>? apiUnitIds;

  @override
  UnitOrFlatPropertyStepThreeModel copyWith({
    List<UnitOrFlatPropertyDetails>? units,
  }) {
    return UnitOrFlatPropertyStepThreeModel(
      units: units ?? this.units,
      apiUnitIds: apiUnitIds,
    );
  }

  factory UnitOrFlatPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _unitsJson = json["units"];

    return UnitOrFlatPropertyStepThreeModel(
      units: _unitsJson == null
          ? null
          : List<UnitOrFlatPropertyDetails>.from(_unitsJson!.map((x) => UnitOrFlatPropertyDetails.fromJson(x))),

      apiUnitIds: _unitsJson == null ? null : List<int>.from(_unitsJson!.map((x) => x["id"])),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    List<String> _removedImages(UnitOrFlatPropertyDetails? unit) {
      if (unit?.apiImages == null || unit!.apiImages!.isEmpty) return <String>[];

      final _currentRemoteNames = {
        for (final img in unit.images ?? [])
          if (img.remote != null) img.remote!.split('${DAPIEndpoints.baseURL}/').last,
      };

      return [
        for (final previousImage in unit.apiImages!)
          if (!_currentRemoteNames.contains(previousImage)) previousImage,
      ];
    }

    final _removedUnits = <int>[
      ...?apiUnitIds?.where((id) => !(units?.any((u) => u.id == id) ?? false)),
    ];

    return {
      ...Map.fromEntries([
        for (int i = 0; i < (units?.length ?? 0); i++) ...[
          MapEntry('units[$i][unit_id]', units?[i].id),
          MapEntry('units[$i][unit_name]', units?[i].unitNumber),
          MapEntry('units[$i][floor_range]', units?[i].floorRange),
          MapEntry('units[$i][bedroom]', units?[i].bedrooms),
          MapEntry('units[$i][bathroom]', units?[i].bathrooms),
          MapEntry('units[$i][kitchen]', units?[i].kitchens),
          MapEntry('units[$i][balcony]', units?[i].balcony),
          MapEntry('units[$i][condition]', units?[i].condition),
          MapEntry('units[$i][parking_lot]', units?[i].parkingLot),
          MapEntry('units[$i][unit_size]', units?[i].propertySize),
          MapEntry('units[$i][description]', units?[i].description),

          for (int f = 0; f < (units?[i].facilities?.length ?? 0); f++) ...[
            MapEntry('units[$i][facilities][$f]', units?[i].facilities?[f]),
          ],

          for (int a = 0; a < (units?[i].amenities?.length ?? 0); a++) ...[
            MapEntry('units[$i][amenities][$a]', units?[i].amenities?[a]),
          ],

          for (int t = 0; t < (units?[i].tenantPreference?.length ?? 0); t++) ...[
            MapEntry('units[$i][tenant_preference][$t]', units?[i].tenantPreference?[t]),
          ],

          for (int img = 0; img < (units?[i].images?.length ?? 0); img++) ...[
            if (units?[i].images?[img].local?.path.isNotEmpty == true)
              MapEntry('units[$i][images][$img]', units?[i].images?[img].local),
          ],

          // Removed remote images
          ...() {
            final _removedList = _removedImages(units?[i]);
            return [
              for (int r = 0; r < _removedList.length; r++) ...[
                MapEntry('units[$i][remove_images][$r]', _removedList[r]),
              ],
            ];
          }(),
        ],

        for (int i = 0; i < _removedUnits.length; i++) ...[
          MapEntry("removed_unit_ids[$i]", _removedUnits[i]),
        ],
      ]),
    };
  }
}

