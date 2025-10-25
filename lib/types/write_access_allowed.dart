part of '../telegram_api.dart';

/// This object represents a service message about a user allowing a bot to write messages after adding it to the attachment menu, launching a Web App from a link, or accepting an explicit request from a Web App sent by the method requestWriteAccess.
@JsonSerializable()
class WriteAccessAllowed {
  /// Optional. True, if the access was granted after the user accepted an explicit request from a Web App sent by the method requestWriteAccess
  @JsonKey(name: 'from_request')
  final bool? fromRequest;

  /// Optional. Name of the Web App, if the access was granted when the Web App was launched from a link
  @JsonKey(name: 'web_app_name')
  final String? webAppName;

  /// Optional. True, if the access was granted when the bot was added to the attachment or side menu
  @JsonKey(name: 'from_attachment_menu')
  final bool? fromAttachmentMenu;

  /// Constructs a [WriteAccessAllowed] instance.
  const WriteAccessAllowed({this.fromRequest, this.webAppName, this.fromAttachmentMenu});

  /// Creates a [WriteAccessAllowed] instance from a JSON map.
  factory WriteAccessAllowed.fromJson(Map<String, dynamic> json) => _$WriteAccessAllowedFromJson(json);

  /// Converts a [WriteAccessAllowed] instance to a JSON map.
  Map<String, dynamic> toJson() => _$WriteAccessAllowedToJson(this);
}
