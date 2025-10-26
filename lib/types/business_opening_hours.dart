part of '../telegram_api.dart';

/// Describes the opening hours of a business.
@JsonSerializable()
class BusinessOpeningHours {
  /// Unique name of the time zone for which the opening hours are defined
  @JsonKey(name: 'time_zone_name')
  final String timeZoneName;

  /// List of time intervals describing business opening hours
  @JsonKey(name: 'opening_hours')
  final List<BusinessOpeningHoursInterval> openingHours;

  /// Constructs a [BusinessOpeningHours] instance.
  const BusinessOpeningHours({required this.timeZoneName, required this.openingHours});

  /// Creates a [BusinessOpeningHours] instance from a JSON map.
  factory BusinessOpeningHours.fromJson(Map<String, dynamic> json) => _$BusinessOpeningHoursFromJson(json);

  /// Converts a [BusinessOpeningHours] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessOpeningHoursToJson(this);
}
