import '../../../core/core.dart';
import '_property_step_one_model.dart';

//-----------------Add Property Step Two-----------------//
class AddPropertyStepTwoModel extends AddPropertyStepModelBase {
  final String? adTitle;
  final String? description;
  final String? completionYear;
  final String? address;
  final String? country;
  final String? state;
  final String? city;
  final String? postalCode;
  final List<DynamicFileType>? coverImages;
  final DynamicFileType? floorPlanImage;
  final List<String>? apiCoverImages;

  AddPropertyStepTwoModel({
    this.adTitle,
    this.description,
    this.completionYear,
    this.address,
    this.country,
    this.state,
    this.city,
    this.postalCode,
    this.coverImages,
    this.floorPlanImage,
    this.apiCoverImages,
  });

  @override
  AddPropertyStepTwoModel copyWith({
    String? adTitle,
    String? description,
    String? completionYear,
    String? address,
    String? country,
    String? state,
    String? city,
    String? postalCode,
    List<DynamicFileType>? coverImages,
    DynamicFileType? floorPlanImage,
  }) {
    return AddPropertyStepTwoModel(
      adTitle: adTitle ?? this.adTitle,
      description: description ?? this.description,
      completionYear: completionYear ?? this.completionYear,
      address: address ?? this.address,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      coverImages: coverImages ?? this.coverImages,
      floorPlanImage: floorPlanImage ?? this.floorPlanImage,
      apiCoverImages: apiCoverImages,
    );
  }

  factory AddPropertyStepTwoModel.fromJson(Map<String, dynamic> json) {
    final _detailsJson = json["property_detail"];
    final _addressJson = json["address_info"];

    return AddPropertyStepTwoModel(
      adTitle: _detailsJson?["property_info"]?["property_title"],
      description: _detailsJson?["property_info"]?["property_description"],
      completionYear: json["rent_info"]?["completion_year"]?.toString(),
      address: _addressJson?["address"],
      country: _addressJson?["country"],
      state: _addressJson?["state"],
      city: _addressJson?["city"],
      postalCode: _addressJson?["postcode"],
      floorPlanImage: _detailsJson?["floorplan_image"] == null
          ? null
          : DynamicFileType(remote: _detailsJson?["floorplan_image"]),
      coverImages: json["cover_image"] == null
          ? null
          : List<DynamicFileType>.from(json["cover_image"].map((x) => DynamicFileType(remote: x))),

      apiCoverImages: json["cover_image"] == null ? null : List<String>.from(json["cover_image"].map((x) => x)),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final _coverImages = [
      ...?coverImages?.where((image) => image.local?.path.isNotEmpty == true).map((image) => image.local),
    ];

    final _removedImages = (() {
      if (apiCoverImages == null || apiCoverImages!.isEmpty) return <String>[];

      final _currentRemoteNames = {
        for (final img in coverImages ?? [])
          if (img.remote != null) img.remote!.split('${DAPIEndpoints.baseURL}/').last,
      };

      return [
        for (final previousImage in apiCoverImages!)
          if (!_currentRemoteNames.contains(previousImage)) previousImage,
      ];
    })();

    return {
      "property_info[property_title]": adTitle,
      "property_info[property_description]": description,
      "rent_info[completion_year]": completionYear,
      "address_info[address]": address,
      "address_info[country]": country,
      "address_info[state]": state,
      "address_info[city]": city,
      "address_info[postcode]": postalCode,

      // Images
      if (_coverImages.isNotEmpty) ...{
        ..._coverImages.asMap().map(
          (idx, value) => MapEntry("cover_image[$idx]", value),
        ),
      },

      if (floorPlanImage?.local?.path.isNotEmpty == true) ...{
        "floorplan_image": floorPlanImage?.local,
      },

      // Removed Image [Only when updating property]
      if (_removedImages.isNotEmpty)
        ..._removedImages.asMap().map((idx, value) {
          return MapEntry("cover_removed_images[$idx]", value);
        }),
    };
  }
}

