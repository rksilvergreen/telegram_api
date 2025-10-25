part of '../telegram_api.dart';

/// Changes the first and last name of a managed business account. Requires the can_change_name business bot right. Returns True on success.
@JsonSerializable()
class SetBusinessAccountName {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// The new value of the first name for the business account; 1-64 characters
  @JsonKey(name: 'first_name')
  final String firstName;

  /// The new value of the last name for the business account; 0-64 characters
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Constructs a [SetBusinessAccountName] instance.
  const SetBusinessAccountName({required this.businessConnectionId, required this.firstName, this.lastName});

  /// Creates a [SetBusinessAccountName] instance from a JSON map.
  factory SetBusinessAccountName.fromJson(Map<String, dynamic> json) => _$SetBusinessAccountNameFromJson(json);

  /// Converts a [SetBusinessAccountName] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetBusinessAccountNameToJson(this);
}
