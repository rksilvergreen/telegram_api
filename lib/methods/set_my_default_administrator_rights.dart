part of '../telegram_api.dart';

/// Use this method to change the default administrator rights requested by the bot when it's added as an administrator to groups or channels. These rights will be suggested to users, but they are free to modify the list before adding the bot. Returns True on success.
@JsonSerializable()
class SetMyDefaultAdministratorRights {
  /// A JSON-serialized object describing new default administrator rights. If not specified, the default administrator rights will be cleared.
  final ChatAdministratorRights? rights;

  /// Pass True to change the default administrator rights of the bot in channels. Otherwise, the default administrator rights of the bot for groups and supergroups will be changed.
  @JsonKey(name: 'for_channels')
  final bool? forChannels;

  /// Constructs a [SetMyDefaultAdministratorRights] instance.
  const SetMyDefaultAdministratorRights({this.rights, this.forChannels});

  /// Creates a [SetMyDefaultAdministratorRights] instance from a JSON map.
  factory SetMyDefaultAdministratorRights.fromJson(Map<String, dynamic> json) =>
      _$SetMyDefaultAdministratorRightsFromJson(json);

  /// Converts a [SetMyDefaultAdministratorRights] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetMyDefaultAdministratorRightsToJson(this);
}
