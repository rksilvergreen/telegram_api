part of '../telegram_api.dart';

/// Use this method to get the current bot short description for the given user language. Returns BotShortDescription on success.
@JsonSerializable()
class GetMyShortDescription {
  /// A two-letter ISO 639-1 language code or an empty string
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [GetMyShortDescription] instance.
  const GetMyShortDescription({this.languageCode});

  /// Creates a [GetMyShortDescription] instance from a JSON map.
  factory GetMyShortDescription.fromJson(Map<String, dynamic> json) => _$GetMyShortDescriptionFromJson(json);

  /// Converts a [GetMyShortDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMyShortDescriptionToJson(this);
}
