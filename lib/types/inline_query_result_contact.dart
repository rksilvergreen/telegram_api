part of '../telegram_api.dart';

/// Represents a contact with a phone number. By default, this contact will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the contact.
@JsonSerializable()
class InlineQueryResultContact extends InlineQueryResult {
  /// Type of the result, must be contact
  final String type;

  /// Unique identifier for this result, 1-64 Bytes
  final String id;

  /// Contact's phone number
  @JsonKey(name: 'phone_number')
  final String phoneNumber;

  /// Contact's first name
  @JsonKey(name: 'first_name')
  final String firstName;

  /// Optional. Contact's last name
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Optional. Additional data about the contact in the form of a vCard, 0-2048 bytes
  final String? vcard;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the contact
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Optional. Url of the thumbnail for the result
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;

  /// Optional. Thumbnail width
  @JsonKey(name: 'thumbnail_width')
  final int? thumbnailWidth;

  /// Optional. Thumbnail height
  @JsonKey(name: 'thumbnail_height')
  final int? thumbnailHeight;

  /// Constructs a [InlineQueryResultContact] instance.
  const InlineQueryResultContact({
    
    required this.id,
    required this.phoneNumber,
    required this.firstName,
    this.lastName,
    this.vcard,
    this.replyMarkup,
    this.inputMessageContent,
    this.thumbnailUrl,
    this.thumbnailWidth,
    this.thumbnailHeight,
  }) : type = 'contact';

  /// Creates a [InlineQueryResultContact] instance from a JSON map.
  factory InlineQueryResultContact.fromJson(Map<String, dynamic> json) => _$InlineQueryResultContactFromJson(json);

  /// Converts a [InlineQueryResultContact] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultContactToJson(this);
}
