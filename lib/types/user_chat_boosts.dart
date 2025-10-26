part of '../telegram_api.dart';

/// This object represents a list of boosts added to a chat by a user.
@JsonSerializable()
class UserChatBoosts {
  /// The list of boosts added to the chat by the user
  final List<ChatBoost> boosts;

  /// Constructs a [UserChatBoosts] instance.
  const UserChatBoosts({required this.boosts});

  /// Creates a [UserChatBoosts] instance from a JSON map.
  factory UserChatBoosts.fromJson(Map<String, dynamic> json) => _$UserChatBoostsFromJson(json);

  /// Converts a [UserChatBoosts] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UserChatBoostsToJson(this);
}
