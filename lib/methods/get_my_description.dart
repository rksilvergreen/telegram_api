part of '../telegram_api.dart';

/// Use this method to get the current bot description for the given user language. Returns BotDescription on success.
@JsonSerializable()
class GetMyDescription {
  /// A two-letter ISO 639-1 language code or an empty string
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [GetMyDescription] instance.
  const GetMyDescription({this.languageCode});

  /// Creates a [GetMyDescription] instance from a JSON map.
  factory GetMyDescription.fromJson(Map<String, dynamic> json) => _$GetMyDescriptionFromJson(json);

  /// Converts a [GetMyDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMyDescriptionToJson(this);
}
