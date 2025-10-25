part of '../telegram_api.dart';

/// Use this method to receive incoming updates using long polling (wiki). Returns an Array of Update objects.
@JsonSerializable()
class GetUpdates {
  /// Identifier of the first update to be returned. Must be greater by one than the highest among the identifiers of previously received updates. By default, updates starting with the earliest unconfirmed update are returned. An update is considered confirmed as soon as getUpdates is called with an offset higher than its update_id. The negative offset can be specified to retrieve updates starting from -offset update from the end of the updates queue. All previous updates will be forgotten.
  final int? offset;

  /// Limits the number of updates to be retrieved. Values between 1-100 are accepted. Defaults to 100.
  final int? limit;

  /// Timeout in seconds for long polling. Defaults to 0, i.e. usual short polling. Should be positive, short polling should be used for testing purposes only.
  final int? timeout;

  /// A JSON-serialized list of the update types you want your bot to receive. For example, specify ["message", "edited_channel_post", "callback_query"] to only receive updates of these types. See Update for a complete list of available update types. Specify an empty list to receive all update types except chat_member, message_reaction, and message_reaction_count (default). If not specified, the previous setting will be used. Please note that this parameter doesn't affect updates created before the call to getUpdates, so unwanted updates may be received for a short period of time.
  @JsonKey(name: 'allowed_updates')
  final List<String>? allowedUpdates;

  /// Constructs a [GetUpdates] instance.
  const GetUpdates({this.offset, this.limit, this.timeout, this.allowedUpdates});

  /// Creates a [GetUpdates] instance from a JSON map.
  factory GetUpdates.fromJson(Map<String, dynamic> json) => _$GetUpdatesFromJson(json);

  /// Converts a [GetUpdates] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetUpdatesToJson(this);
}
