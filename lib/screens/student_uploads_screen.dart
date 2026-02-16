import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class StudentUploadsScreen extends StatefulWidget {
  @override
  _StudentUploadsScreenState createState() => _StudentUploadsScreenState();
}

class _StudentUploadsScreenState extends State<StudentUploadsScreen> {
  List<Map<String, dynamic>> uploadedFiles = [];

  @override
  void initState() {
    super.initState();
    _createFolders();
    _loadUploadedFiles();
  }

  Future<void> _createFolders() async {
    final imageDir = Directory('L:/SIH/learnxplore/lib/uploads/images');
    final videoDir = Directory('L:/SIH/learnxplore/lib/uploads/videos');
    if (!await imageDir.exists()) await imageDir.create(recursive: true);
    if (!await videoDir.exists()) await videoDir.create(recursive: true);
  }

  Future<void> _loadUploadedFiles() async {
    final imageDir = Directory('L:/SIH/learnxplore/lib/uploads/images');
    final videoDir = Directory('L:/SIH/learnxplore/lib/uploads/videos');
    List<Map<String, dynamic>> files = [];
    if (await imageDir.exists()) {
      for (var f in imageDir.listSync()) {
        if (f is File) files.add({'type': 'image', 'path': f.path});
      }
    }
    if (await videoDir.exists()) {
      for (var f in videoDir.listSync()) {
        if (f is File) files.add({'type': 'video', 'path': f.path});
      }
    }
    setState(() {
      uploadedFiles = files;
    });
  }

  Future<void> _pickFile(ImageSource source, {bool isVideo = false}) async {
    final picker = ImagePicker();
    final pickedFile = isVideo
        ? await picker.pickVideo(source: source)
        : await picker.pickImage(source: source);
    if (pickedFile != null) {
      final folder = isVideo ? 'L:/SIH/learnxplore/lib/uploads/videos' : 'L:/SIH/learnxplore/lib/uploads/images';
      final dir = Directory(folder);
      if (!await dir.exists()) await dir.create(recursive: true);
      final savePath = '${dir.path}/${DateTime.now().millisecondsSinceEpoch}_${pickedFile.name}';
      await File(pickedFile.path).copy(savePath);
      await _loadUploadedFiles();
    }
  }

  Widget _buildGridItem(Map<String, dynamic> file) {
    if (file['type'] == 'image') {
      return GestureDetector(
        onTap: () => showDialog(
          context: context,
          builder: (_) => Dialog(child: Image.file(File(file['path']))),
        ),
        child: Image.file(File(file['path']), fit: BoxFit.cover),
      );
    } else {
      return GestureDetector(
        onTap: () => showDialog(
          context: context,
          builder: (_) => Dialog(child: VideoPlayerWidget(file['path'])),
        ),
        child: Stack(
          children: [
            Container(
              color: Colors.black12,
              child: Center(child: Icon(Icons.videocam, size: 40)),
            ),
            Positioned(
              bottom: 8, right: 8,
              child: Icon(Icons.play_circle_fill, color: Colors.white, size: 32),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = MediaQuery.of(context).size.width > 600 ? 4 : 2;
    return Scaffold(
      appBar: AppBar(title: Text('Uploads')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () => _pickFile(ImageSource.gallery, isVideo: false),
                  child: Text('Upload Image'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _pickFile(ImageSource.gallery, isVideo: true),
                  child: Text('Upload Video'),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: uploadedFiles.length,
              itemBuilder: (_, i) => _buildGridItem(uploadedFiles[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String path;
  VideoPlayerWidget(this.path);
  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}
class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.path))
      ..initialize().then((_) => setState(() {}));
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
      ? Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
            IconButton(
              icon: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
              onPressed: () {
                setState(() {
                  _controller.value.isPlaying ? _controller.pause() : _controller.play();
                });
              },
            ),
          ],
        )
      : Center(child: CircularProgressIndicator());
  }
}
