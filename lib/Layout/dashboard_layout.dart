import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:aura_player/Pages/home_page.dart';
import 'package:aura_player/Pages/extra_page.dart';
import 'package:aura_player/Pages/videos_page.dart';
import 'package:aura_player/Models/video_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int currentIndex = 0;
  bool isStorageGranted = false;
  bool isLoading = true;

  List<Widget> pages = [HomePage(), VideosPage(), ExtraPage()];
  List<VideoModel> videos = [];

  void onItemTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;

      if (androidInfo.version.sdkInt <= 32) {
        PermissionStatus status = await Permission.storage.request();
        return status.isGranted;
      } else {
        final statuses = await [
          Permission.photos,
          Permission.videos,
          Permission.audio,
        ].request();

        return statuses[Permission.photos]!.isGranted &&
            statuses[Permission.videos]!.isGranted &&
            statuses[Permission.audio]!.isGranted;
      }
    }
    return false;
  }

  Future<void> getVideoFiles() async {
    List<VideoModel> videoList = [];
    bool permissionStatus = await requestStoragePermission();
    if (!permissionStatus) {
      return;
    }

    final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.video,
    );

    for (final album in albums){
      final List<AssetEntity> fetchedVideos = await album.getAssetListPaged(page: 0, size: 1000);

      for (final video in fetchedVideos){
        final File? file = await video.file;

        if (file == null) continue;

        final Uint8List? thumbnailData = await video.thumbnailDataWithSize(const ThumbnailSize(300, 300));

        videoList.add(
          VideoModel(
            title: video.title ?? "Unknown",
            thumbnail: thumbnailData,
            videoUrl: file.path,
            duration:
            video.duration.toDouble(),
            resolution:
            "${video.width}x${video.height}",
          ),
        );
      }
    }

    setState(() {
      isLoading = false;
      isStorageGranted = true;
      videos = videoList;
    });
    return;
  }

  @override
  void initState() {
    getVideoFiles();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator.adaptive())
          : pages[currentIndex],
      floatingActionButton: currentIndex == 0
          ? FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.shuffle),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onItemTapped,
        destinations: <NavigationDestination>[
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.video_camera_back_outlined),
            selectedIcon: const Icon(Icons.video_camera_back),
            label: 'Videos',
          ),
          NavigationDestination(
            icon: const Icon(Icons.more_horiz_outlined),
            selectedIcon: const Icon(Icons.more_horiz),
            label: 'Extra',
          ),
        ],
      ),
    );
  }
}
