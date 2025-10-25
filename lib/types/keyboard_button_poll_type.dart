part of '../telegram_api.dart';

/// This object represents type of a poll, which is allowed to be created and sent when the corresponding button is pressed.
@JsonSerializable()
class KeyboardButtonPollType {
  /// Optional. If quiz is passed, the user will be allowed to create only polls in the quiz mode. If regular is passed, only regular polls will be allowed. Otherwise, the user will be allowed to create a poll of any type.
  final String? type;

  /// Constructs a [KeyboardButtonPollType] instance.
  const KeyboardButtonPollType({this.type});

  /// Creates a [KeyboardButtonPollType] instance from a JSON map.
  factory KeyboardButtonPollType.fromJson(Map<String, dynamic> json) => _$KeyboardButtonPollTypeFromJson(json);

  /// Converts a [KeyboardButtonPollType] instance to a JSON map.
  Map<String, dynamic> toJson() => _$KeyboardButtonPollTypeToJson(this);
}
