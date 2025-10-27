part of '../telegram_api.dart';

/// This object represents the content of a message to be sent as a result of an inline query. Telegram clients currently support the following 5 types: - InputTextMessageContent - InputLocationMessageContent - InputVenueMessageContent - InputContactMessageContent - InputInvoiceMessageContent
abstract class InputMessageContent {
  /// Constructs a [InputMessageContent] instance.
  const InputMessageContent();

  /// Creates a [InputMessageContent] instance from a JSON map.
  /// Differentiates subtypes based on unique structural fields since there is no discriminator field.
  factory InputMessageContent.fromJson(Map<String, dynamic> json) {
    // InputTextMessageContent has 'message_text' field (unique identifier)
    if (json.containsKey('message_text')) {
      return InputTextMessageContent.fromJson(json);
    }
    // InputContactMessageContent has 'phone_number' field (unique identifier)
    if (json.containsKey('phone_number')) {
      return InputContactMessageContent.fromJson(json);
    }
    // InputInvoiceMessageContent has 'payload' field (unique identifier)
    if (json.containsKey('payload')) {
      return InputInvoiceMessageContent.fromJson(json);
    }
    // InputVenueMessageContent has both 'title' and 'address' (unique combination)
    // Must check before InputLocationMessageContent since venue also has latitude/longitude
    if (json.containsKey('title') && json.containsKey('address') && json.containsKey('latitude')) {
      return InputVenueMessageContent.fromJson(json);
    }
    // InputLocationMessageContent has 'latitude' and 'longitude' but not 'title' and 'address'
    if (json.containsKey('latitude') && json.containsKey('longitude')) {
      return InputLocationMessageContent.fromJson(json);
    }
    // If none of the above match, throw an error
    throw ArgumentError('Unable to determine InputMessageContent type from JSON structure');
  }

  /// Converts a [InputMessageContent] instance to a JSON map.
  Map<String, dynamic> toJson();
}
