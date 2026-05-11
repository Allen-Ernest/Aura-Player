import 'dart:typed_data';

class VideoModel {
  String title;
  Uint8List? thumbnail;
  String videoUrl;
  double duration;
  String resolution;
  bool isBookmarked;
  String? subTitlePath;

  VideoModel({
    required this.title,
    required this.thumbnail,
    required this.videoUrl,
    required this.resolution,
    required this.duration,
    this.isBookmarked = false,
    this.subTitlePath
  });
}