import 'package:flutter/material.dart';
import 'package:aura_player/Models/video_model.dart';
import 'package:permission_handler/permission_handler.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<VideoModel> videos = [];
  bool isLoading = true;
  bool permissionStatus = false;

  Future<bool> getStoragePermission() async {
    var status = await Permission.storage.status;
    if (status == PermissionStatus.granted) return true;

    PermissionStatus storagePermission = await Permission.storage.request();

    if (storagePermission.isGranted) {
      return true;
    } else {
      return false;
    }
  }

  Future<void> getVideoFiles() async {
    bool isPermissionGranted = await getStoragePermission();
  }

  @override
  initState() {
    super.initState();
    getVideoFiles();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? CircularProgressIndicator.adaptive()
        : SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: permissionStatus
                ? Center(
                    child: Column(
                      children: [
                        const Text(
                          "Storage permission is not granted, please grant storage permission to access video files",
                        ),
                        ElevatedButton(
                          onPressed: () {
                            getVideoFiles();
                          },
                          child: const Text('Grant Permission'),
                        ),
                      ],
                    ),
                  )
                : Column(),
          );
  }
}