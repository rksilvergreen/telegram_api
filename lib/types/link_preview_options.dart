part of '../telegram_api.dart';

/// Describes the options used for link preview generation.
@JsonSerializable()
class LinkPreviewOptions {
  /// Optional. True, if the link preview is disabled
  @JsonKey(name: 'is_disabled')
  final bool? isDisabled;

  /// Optional. URL to use for the link preview. If empty, then the first URL found in the message text will be used
  final String? url;

  /// Optional. True, if the media in the link preview is supposed to be shrunk; ignored if the URL isn't explicitly specified or media size change isn't supported for the preview
  @JsonKey(name: 'prefer_small_media')
  final bool? preferSmallMedia;

  /// Optional. True, if the media in the link preview is supposed to be enlarged; ignored if the URL isn't explicitly specified or media size change isn't supported for the preview
  @JsonKey(name: 'prefer_large_media')
  final bool? preferLargeMedia;

  /// Optional. True, if the link preview must be shown above the message text; otherwise, the link preview will be shown below the message text
  @JsonKey(name: 'show_above_text')
  final bool? showAboveText;

  /// Constructs a [LinkPreviewOptions] instance.
  const LinkPreviewOptions({
    this.isDisabled,
    this.url,
    this.preferSmallMedia,
    this.preferLargeMedia,
    this.showAboveText,
  });

  /// Creates a [LinkPreviewOptions] instance from a JSON map.
  factory LinkPreviewOptions.fromJson(Map<String, dynamic> json) => _$LinkPreviewOptionsFromJson(json);

  /// Converts a [LinkPreviewOptions] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LinkPreviewOptionsToJson(this);
}
