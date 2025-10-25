part of '../telegram_api.dart';

/// This object represents an inline keyboard button that copies specified text to the clipboard.
@JsonSerializable()
class CopyTextButton {
  /// The text to be copied to the clipboard; 1-256 characters
  final String text;

  /// Constructs a [CopyTextButton] instance.
  const CopyTextButton({required this.text});

  /// Creates a [CopyTextButton] instance from a JSON map.
  factory CopyTextButton.fromJson(Map<String, dynamic> json) => _$CopyTextButtonFromJson(json);

  /// Converts a [CopyTextButton] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CopyTextButtonToJson(this);
}
