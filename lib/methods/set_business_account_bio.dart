part of '../telegram_api.dart';

/// Changes the bio of a managed business account. Requires the can_change_bio business bot right. Returns True on success.
@JsonSerializable()
class SetBusinessAccountBio {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// The new value of the bio for the business account; 0-140 characters
  final String? bio;

  /// Constructs a [SetBusinessAccountBio] instance.
  const SetBusinessAccountBio({required this.businessConnectionId, this.bio});

  /// Creates a [SetBusinessAccountBio] instance from a JSON map.
  factory SetBusinessAccountBio.fromJson(Map<String, dynamic> json) => _$SetBusinessAccountBioFromJson(json);

  /// Converts a [SetBusinessAccountBio] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetBusinessAccountBioToJson(this);
}
