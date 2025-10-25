part of '../telegram_api.dart';

/// Use this method to get the current bot name for the given user language. Returns BotName on success.
@JsonSerializable()
class GetMyName {
  /// A two-letter ISO 639-1 language code or an empty string
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [GetMyName] instance.
  const GetMyName({this.languageCode});

  /// Creates a [GetMyName] instance from a JSON map.
  factory GetMyName.fromJson(Map<String, dynamic> json) => _$GetMyNameFromJson(json);

  /// Converts a [GetMyName] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMyNameToJson(this);
}
