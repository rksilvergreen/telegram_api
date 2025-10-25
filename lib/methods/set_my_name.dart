part of '../telegram_api.dart';

/// Use this method to change the bot's name. Returns True on success.
@JsonSerializable()
class SetMyName {
  /// New bot name; 0-64 characters. Pass an empty string to remove the dedicated name for the given language.
  final String? name;

  /// A two-letter ISO 639-1 language code. If empty, the name will be shown to all users for whose language there is no dedicated name.
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [SetMyName] instance.
  const SetMyName({this.name, this.languageCode});

  /// Creates a [SetMyName] instance from a JSON map.
  factory SetMyName.fromJson(Map<String, dynamic> json) => _$SetMyNameFromJson(json);

  /// Converts a [SetMyName] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetMyNameToJson(this);
}
