part of '../telegram_api.dart';

/// This object represents the content of a message to be sent as a result of an inline query. Telegram clients currently support the following 5 types: - InputTextMessageContent - InputLocationMessageContent - InputVenueMessageContent - InputContactMessageContent - InputInvoiceMessageContent
@JsonSerializable()
class InputMessageContent {
  /// Constructs a [InputMessageContent] instance.
  const InputMessageContent();

  /// Creates a [InputMessageContent] instance from a JSON map.
  factory InputMessageContent.fromJson(Map<String, dynamic> json) => _$InputMessageContentFromJson(json);

  /// Converts a [InputMessageContent] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputMessageContentToJson(this);
}
