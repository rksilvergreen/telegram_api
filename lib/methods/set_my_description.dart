part of '../telegram_api.dart';

/// Use this method to change the bot's description, which is shown in the chat with the bot if the chat is empty. Returns True on success.
@JsonSerializable()
class SetMyDescription {
  /// New bot description; 0-512 characters. Pass an empty string to remove the dedicated description for the given language.
  final String? description;

  /// A two-letter ISO 639-1 language code. If empty, the description will be applied to all users for whose language there is no dedicated description.
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [SetMyDescription] instance.
  const SetMyDescription({this.description, this.languageCode});

  /// Creates a [SetMyDescription] instance from a JSON map.
  factory SetMyDescription.fromJson(Map<String, dynamic> json) => _$SetMyDescriptionFromJson(json);

  /// Converts a [SetMyDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetMyDescriptionToJson(this);
}
