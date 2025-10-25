part of '../telegram_api.dart';

/// Use this method to get the current default administrator rights of the bot. Returns ChatAdministratorRights on success.
@JsonSerializable()
class GetMyDefaultAdministratorRights {
  /// Pass True to get default administrator rights of the bot in channels. Otherwise, default administrator rights of the bot for groups and supergroups will be returned.
  @JsonKey(name: 'for_channels')
  final bool? forChannels;

  /// Constructs a [GetMyDefaultAdministratorRights] instance.
  const GetMyDefaultAdministratorRights({this.forChannels});

  /// Creates a [GetMyDefaultAdministratorRights] instance from a JSON map.
  factory GetMyDefaultAdministratorRights.fromJson(Map<String, dynamic> json) =>
      _$GetMyDefaultAdministratorRightsFromJson(json);

  /// Converts a [GetMyDefaultAdministratorRights] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMyDefaultAdministratorRightsToJson(this);
}
