import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';

class EditorScreen extends StatefulWidget {
  final String? videoPath;
  EditorScreen({this.videoPath});
  @override
  _EditorScreenState createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  VideoPlayerController? _controller;
  bool processing = false;
  String? srtPath;

  Future<void> pickVideo() async {
    final res = await FilePicker.platform.pickFiles(type: FileType.video);
    if (res != null && res.files.single.path != null) {
      final path = res.files.single.path!;
      _controller?.dispose();
      _controller = VideoPlayerController.file(File(path))
        ..initialize().then((_) { setState((){}); _controller!.play(); });
    }
  }

  Future<void> generateAutoSubtitles() async {
    // Placeholder: call your backend which runs Whisper and returns SRT
    setState(() => processing = true);
    await Future.delayed(Duration(seconds: 2));
    // create dummy srt path or show preview
    setState(() { processing = false; srtPath = null; });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Transcription finished (placeholder)')));
  }

  Future<void> burnSubtitlesAndExport() async {
    if (srtPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Generate subtitles first')));
      return;
    }
    setState(() => processing = true);
    await Future.delayed(Duration(seconds: 2));
    setState(() => processing = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export done (placeholder)')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Editor')),
      body: Column(
        children: [
          Expanded(
            child: _controller == null || !_controller!.value.isInitialized ? Center(child: Text('Pick a video to start')) : AspectRatio(aspectRatio: _controller!.value.aspectRatio, child: VideoPlayer(_controller!)),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(onPressed: pickVideo, child: Text('Pick Video')),
                ElevatedButton(onPressed: generateAutoSubtitles, child: Text('Auto Subtitles')),
                ElevatedButton(onPressed: burnSubtitlesAndExport, child: Text('Export')),
              ],
            ),
          ),
          if (processing) LinearProgressIndicator()
        ],
      ),
    );
  }
}
