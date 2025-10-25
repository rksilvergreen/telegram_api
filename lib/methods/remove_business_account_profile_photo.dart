part of '../telegram_api.dart';

/// Removes the current profile photo of a managed business account. Requires the can_edit_profile_photo business bot right. Returns True on success.
@JsonSerializable()
class RemoveBusinessAccountProfilePhoto {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Pass True to remove the public photo, which is visible even if the main photo is hidden by the business account's privacy settings. After the main photo is removed, the previous profile photo (if present) becomes the main photo.
  @JsonKey(name: 'is_public')
  final bool? isPublic;

  /// Constructs a [RemoveBusinessAccountProfilePhoto] instance.
  const RemoveBusinessAccountProfilePhoto({required this.businessConnectionId, this.isPublic});

  /// Creates a [RemoveBusinessAccountProfilePhoto] instance from a JSON map.
  factory RemoveBusinessAccountProfilePhoto.fromJson(Map<String, dynamic> json) =>
      _$RemoveBusinessAccountProfilePhotoFromJson(json);

  /// Converts a [RemoveBusinessAccountProfilePhoto] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RemoveBusinessAccountProfilePhotoToJson(this);
}
