part of '../telegram_api.dart';

/// Describes the birthdate of a user.
@JsonSerializable()
class Birthdate {
  /// Day of the user's birth; 1-31
  final int day;

  /// Month of the user's birth; 1-12
  final int month;

  /// Optional. Year of the user's birth
  final int? year;

  /// Constructs a [Birthdate] instance.
  const Birthdate({required this.day, required this.month, this.year});

  /// Creates a [Birthdate] instance from a JSON map.
  factory Birthdate.fromJson(Map<String, dynamic> json) => _$BirthdateFromJson(json);

  /// Converts a [Birthdate] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BirthdateToJson(this);
}
