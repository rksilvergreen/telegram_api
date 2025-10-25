part of '../telegram_api.dart';

/// Use this method to get information about the connection of the bot with a business account. Returns a BusinessConnection object on success.
@JsonSerializable()
class GetBusinessConnection {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Constructs a [GetBusinessConnection] instance.
  const GetBusinessConnection({required this.businessConnectionId});

  /// Creates a [GetBusinessConnection] instance from a JSON map.
  factory GetBusinessConnection.fromJson(Map<String, dynamic> json) => _$GetBusinessConnectionFromJson(json);

  /// Converts a [GetBusinessConnection] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetBusinessConnectionToJson(this);
}
