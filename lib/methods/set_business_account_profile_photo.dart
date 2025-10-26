part of '../telegram_api.dart';

/// Changes the profile photo of a managed business account. Requires the can_edit_profile_photo business bot right. Returns True on success.
@JsonSerializable()
class SetBusinessAccountProfilePhoto {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// The new profile photo to set
  @InputProfilePhotoConverter()
  final InputProfilePhoto photo;

  /// Pass True to set the public photo, which will be visible even if the main photo is hidden by the business account's privacy settings. An account can have only one public photo.
  @JsonKey(name: 'is_public')
  final bool? isPublic;

  /// Constructs a [SetBusinessAccountProfilePhoto] instance.
  const SetBusinessAccountProfilePhoto({required this.businessConnectionId, required this.photo, this.isPublic});

  /// Creates a [SetBusinessAccountProfilePhoto] instance from a JSON map.
  factory SetBusinessAccountProfilePhoto.fromJson(Map<String, dynamic> json) =>
      _$SetBusinessAccountProfilePhotoFromJson(json);

  /// Converts a [SetBusinessAccountProfilePhoto] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetBusinessAccountProfilePhotoToJson(this);
}
