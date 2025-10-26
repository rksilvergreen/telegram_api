part of '../telegram_api.dart';

/// Contains information about the start page settings of a Telegram Business account.
@JsonSerializable()
class BusinessIntro {
  /// Optional. Title text of the business intro
  final String? title;

  /// Optional. Message text of the business intro
  final String? message;

  /// Optional. Sticker of the business intro
  final Sticker? sticker;

  /// Constructs a [BusinessIntro] instance.
  const BusinessIntro({this.title, this.message, this.sticker});

  /// Creates a [BusinessIntro] instance from a JSON map.
  factory BusinessIntro.fromJson(Map<String, dynamic> json) => _$BusinessIntroFromJson(json);

  /// Converts a [BusinessIntro] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessIntroToJson(this);
}
