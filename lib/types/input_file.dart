part of '../telegram_api.dart';

/// This object represents the contents of a file to be uploaded. Must be posted using multipart/form-data in the usual way that files are uploaded via the browser.
@JsonSerializable()
class InputFile {
  /// Constructs a [InputFile] instance.
  const InputFile();

  /// Creates a [InputFile] instance from a JSON map.
  factory InputFile.fromJson(Map<String, dynamic> json) => _$InputFileFromJson(json);

  /// Converts a [InputFile] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputFileToJson(this);
}
