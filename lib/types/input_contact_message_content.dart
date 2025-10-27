part of '../telegram_api.dart';

/// Represents the content of a contact message to be sent as the result of an inline query.
@JsonSerializable()
class InputContactMessageContent extends InputMessageContent {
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

  /// Constructs a [InputContactMessageContent] instance.
  const InputContactMessageContent({required this.phoneNumber, required this.firstName, this.lastName, this.vcard});

  /// Creates a [InputContactMessageContent] instance from a JSON map.
  factory InputContactMessageContent.fromJson(Map<String, dynamic> json) => _$InputContactMessageContentFromJson(json);

  /// Converts a [InputContactMessageContent] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputContactMessageContentToJson(this);
}
