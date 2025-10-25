part of '../telegram_api.dart';

/// Describes an interval of time during which a business is open.
@JsonSerializable()
class BusinessOpeningHoursInterval {
  /// The minute's sequence number in a week, starting on Monday, marking the start of the time interval during which the business is open; 0 - 7 * 24 * 60
  @JsonKey(name: 'opening_minute')
  final int openingMinute;

  /// The minute's sequence number in a week, starting on Monday, marking the end of the time interval during which the business is open; 0 - 8 * 24 * 60
  @JsonKey(name: 'closing_minute')
  final int closingMinute;

  /// Constructs a [BusinessOpeningHoursInterval] instance.
  const BusinessOpeningHoursInterval({required this.openingMinute, required this.closingMinute});

  /// Creates a [BusinessOpeningHoursInterval] instance from a JSON map.
  factory BusinessOpeningHoursInterval.fromJson(Map<String, dynamic> json) =>
      _$BusinessOpeningHoursIntervalFromJson(json);

  /// Converts a [BusinessOpeningHoursInterval] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessOpeningHoursIntervalToJson(this);
}
