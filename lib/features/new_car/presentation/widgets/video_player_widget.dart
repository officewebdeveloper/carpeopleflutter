// ignore_for_file: library_private_types_in_public_api

import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_material_controls.dart';

class VideoPlayerWidget extends StatefulWidget {
  const VideoPlayerWidget({Key? key, required String filePath})
      : _filePath = filePath,
        super(key: key);

  final String _filePath;

  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;
  Widget playerWidget = const CustomLoadingWidget(pop: true);
  Future<void> initializeVideo() async {
    videoPlayerController = VideoPlayerController.file(
      File(widget._filePath),
    );

    await videoPlayerController.initialize();

    chewieController = ChewieController(
      videoPlayerController: videoPlayerController,
      autoPlay: true,
      looping: false,
      customControls: const CustomMaterialControls(),
    );

    setState(() {
      playerWidget = Material(
        color: Colors.transparent,
        child: Chewie(
          controller: chewieController,
        ),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: playerWidget,
    );
  }
}
