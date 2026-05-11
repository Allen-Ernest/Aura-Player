import 'package:aura_player/Models/video_model.dart';
import 'package:flutter/material.dart';

class VideoContainer extends StatefulWidget {
  const VideoContainer({super.key, required this.videoModel, this.onTap, this.onLongPressed});
  final VideoModel videoModel;
  final VoidCallback? onTap;
  final VoidCallback? onLongPressed;

  @override
  State<VideoContainer> createState() => _VideoContainerState();
}

class _VideoContainerState extends State<VideoContainer> {
  String formatDuration(double seconds){
    Duration duration = Duration(seconds: seconds.toInt());

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    String hours = twoDigits(duration.inHours);
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String secs = twoDigits(duration.inSeconds.remainder(60));

    if (duration.inHours > 0) {
      return "$hours:$minutes:$secs";
    }

    return "$minutes:$secs";
  }
  @override
  Widget build(BuildContext context) {
    VideoModel video = widget.videoModel;

    //TODO: should have a preview playback
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12)
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Thumbnail Section
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: SizedBox(
                  height: 210,
                  width: double.infinity,
                  child: video.thumbnail != null
                      ? Image.memory(
                    video.thumbnail!,
                    fit: BoxFit.cover,
                  )
                      : Container(
                    color: Colors.grey.shade800,
                    child: const Icon(
                      Icons.video_library,
                      color: Colors.white70,
                      size: 50,
                    ),
                  ),
                ),
              ),

              /// Gradient Overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.6),
                      ],
                    ),
                  ),
                ),
              ),

              /// Play Button
              Positioned.fill(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ),
              ),

              /// Duration Badge
              Positioned(
                right: 10,
                bottom: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    formatDuration(video.duration),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),

          /// Video Info Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Small Leading Icon
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.movie,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(width: 12),

                /// Title & Metadata
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        video.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: [
                          Icon(
                            Icons.high_quality,
                            size: 16,
                            color: Colors.grey.shade400,
                          ),

                          const SizedBox(width: 4),

                          Text(
                            video.resolution,
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 12,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Icon(
                            Icons.access_time,
                            size: 16,
                            color: Colors.grey.shade400,
                          ),

                          const SizedBox(width: 4),

                          Text(
                            formatDuration(video.duration),
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                /// More Button
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_vert,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
