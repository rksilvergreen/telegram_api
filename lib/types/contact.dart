part of '../telegram_api.dart';

/// This object represents a phone contact.
@JsonSerializable()
class Contact {
  /// Contact's phone number
  @JsonKey(name: 'phone_number')
  final String phoneNumber;

  /// Contact's first name
  @JsonKey(name: 'first_name')
  final String firstName;

  /// Optional. Contact's last name
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Optional. Contact's user identifier in Telegram. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'user_id')
  final int? userId;

  /// Optional. Additional data about the contact in the form of a vCard
  final String? vcard;

  /// Constructs a [Contact] instance.
  const Contact({required this.phoneNumber, required this.firstName, this.lastName, this.userId, this.vcard});

  /// Creates a [Contact] instance from a JSON map.
  factory Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);

  /// Converts a [Contact] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ContactToJson(this);
}
