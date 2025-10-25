part of '../telegram_api.dart';

/// Use this method to change the bot's short description, which is shown on the bot's profile page and is sent together with the link when users share the bot. Returns True on success.
@JsonSerializable()
class SetMyShortDescription {
  /// New short description for the bot; 0-120 characters. Pass an empty string to remove the dedicated short description for the given language.
  @JsonKey(name: 'short_description')
  final String? shortDescription;

  /// A two-letter ISO 639-1 language code. If empty, the short description will be applied to all users for whose language there is no dedicated short description.
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [SetMyShortDescription] instance.
  const SetMyShortDescription({this.shortDescription, this.languageCode});

  /// Creates a [SetMyShortDescription] instance from a JSON map.
  factory SetMyShortDescription.fromJson(Map<String, dynamic> json) => _$SetMyShortDescriptionFromJson(json);

  /// Converts a [SetMyShortDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetMyShortDescriptionToJson(this);
}
