import 'package:equatable/equatable.dart';

class AssetEntity extends Equatable {
  final int id;
  final String assetType;
  final String originalFilename;
  final double? duration;
  final int fileSize;

  const AssetEntity({
    required this.id,
    required this.assetType,
    required this.originalFilename,
    this.duration,
    required this.fileSize,
  });

  /// Human-readable file size string (e.g. "2.4 MB").
  String get formattedFileSize {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) {
      return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    }
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Friendly label based on MIME category.
  String get typeLabel {
    switch (assetType.toLowerCase()) {
      case 'pdf':
        return 'PDF Document';
      case 'image':
        return 'Image';
      case 'video':
        return 'Video';
      case 'audio':
        return 'Audio';
      default:
        return 'File';
    }
  }

  bool get isPdf => assetType.toLowerCase() == 'pdf';
  bool get isImage => assetType.toLowerCase() == 'image';
  bool get isVideo => assetType.toLowerCase() == 'video';

  @override
  List<Object?> get props => [id, assetType, originalFilename, duration, fileSize];
}

class AssetUrlEntity extends Equatable {
  final String url;
  final String mimeType;
  final int fileSize;

  const AssetUrlEntity({
    required this.url,
    required this.mimeType,
    required this.fileSize,
  });

  @override
  List<Object?> get props => [url, mimeType, fileSize];
}
