// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_country_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredCountryDto _$StoredCountryDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredCountryDto', json, ($checkedConvert) {
      final val = StoredCountryDto(
        id: $checkedConvert('id', (v) => v as String),
        isoCode: $checkedConvert('isoCode', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        popularity: $checkedConvert('popularity', (v) => (v as num?)?.toInt()),
        capital: $checkedConvert('capital', (v) => v as String?),
        region: $checkedConvert('region', (v) => v as String?),
        urbTot: $checkedConvert('urbTot', (v) => (v as num?)?.toDouble()),
        rurTot: $checkedConvert('rurTot', (v) => (v as num?)?.toDouble()),
        gdp: $checkedConvert('gdp', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$StoredCountryDtoToJson(StoredCountryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'isoCode': instance.isoCode,
      'name': instance.name,
      'popularity': instance.popularity,
      'capital': instance.capital,
      'region': instance.region,
      'urbTot': instance.urbTot,
      'rurTot': instance.rurTot,
      'gdp': instance.gdp,
    };
