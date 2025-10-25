part of '../telegram_api.dart';

/// This object represents a service message about new members invited to a video chat.
@JsonSerializable()
class VideoChatParticipantsInvited {
  /// New members that were invited to the video chat
  final List<User> users;

  /// Constructs a [VideoChatParticipantsInvited] instance.
  const VideoChatParticipantsInvited({required this.users});

  /// Creates a [VideoChatParticipantsInvited] instance from a JSON map.
  factory VideoChatParticipantsInvited.fromJson(Map<String, dynamic> json) =>
      _$VideoChatParticipantsInvitedFromJson(json);

  /// Converts a [VideoChatParticipantsInvited] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VideoChatParticipantsInvitedToJson(this);
}
