// ignore_for_file: library_private_types_in_public_api

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_material_controls.dart';

// ignore: must_be_immutable
class CarVideoPlayer extends StatefulWidget {
  final String? filePath;
  const CarVideoPlayer(
    this.filePath, {
    Key? key,
  }) : super(key: key);

  @override
  _CarVideoPlayerState createState() => _CarVideoPlayerState();
}

class _CarVideoPlayerState extends State<CarVideoPlayer> {
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;
  Widget playerWidget = const CustomLoadingWidget(pop: true);
  Future<void> initializeVideo() async {
    videoPlayerController = VideoPlayerController.network(widget.filePath!);

    try {
      await videoPlayerController.initialize();
    } catch (e) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        Navigator.pop(context);
      }
    }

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
