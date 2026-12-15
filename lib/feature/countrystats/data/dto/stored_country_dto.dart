import 'package:json_annotation/json_annotation.dart';

part 'stored_country_dto.g.dart';

@JsonSerializable(createToJson: true)
class StoredCountryDto {
  final String id;
  final String isoCode;
  final String name;
  final int? popularity;
  final String? capital;
  final String? region;
  final double? urbTot;
  final double? rurTot;
  final int? gdp;

  const StoredCountryDto({
    required this.id,
    required this.isoCode,
    required this.name,
    this.popularity,
    this.capital,
    this.region,
    this.urbTot,
    this.rurTot,
    this.gdp,
  });

  factory StoredCountryDto.fromJson(Map<String, dynamic> json) =>
      _$StoredCountryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredCountryDtoToJson(this);
}
