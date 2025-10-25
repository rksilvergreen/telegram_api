part of '../telegram_api.dart';

/// Changes the privacy settings pertaining to incoming gifts in a managed business account. Requires the can_change_gift_settings business bot right. Returns True on success.
@JsonSerializable()
class SetBusinessAccountGiftSettings {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Pass True, if a button for sending a gift to the user or by the business account must always be shown in the input field
  @JsonKey(name: 'show_gift_button')
  final bool showGiftButton;

  /// Types of gifts accepted by the business account
  @JsonKey(name: 'accepted_gift_types')
  final AcceptedGiftTypes acceptedGiftTypes;

  /// Constructs a [SetBusinessAccountGiftSettings] instance.
  const SetBusinessAccountGiftSettings({
    required this.businessConnectionId,
    required this.showGiftButton,
    required this.acceptedGiftTypes,
  });

  /// Creates a [SetBusinessAccountGiftSettings] instance from a JSON map.
  factory SetBusinessAccountGiftSettings.fromJson(Map<String, dynamic> json) =>
      _$SetBusinessAccountGiftSettingsFromJson(json);

  /// Converts a [SetBusinessAccountGiftSettings] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetBusinessAccountGiftSettingsToJson(this);
}
