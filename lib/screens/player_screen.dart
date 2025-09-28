import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class PlayerScreen extends StatefulWidget {
  // const PlayerScreen({super.key});

  Color color;
  ColorFiltered image;
  String title;
  String auth;
  PlayerScreen(this.image, this.auth, this.title, this.color, {super.key});

  @override
  State<PlayerScreen> createState() =>
      _PlayerScreenState(color, image, title, auth);
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final PlayerController playerController;
  Color color;
  ColorFiltered image;
  String title;
  String auth;

  _PlayerScreenState(this.color, this.image, this.title, this.auth);

  @override
  void initState() {
    super.initState();
    playerController = PlayerController();
    _preparePlayer();
  }

  void _preparePlayer() async {
    // 1. Get the temporary directory.
    final tempDir = await getTemporaryDirectory();

    // 2. Load the audio file from your assets.
    final audioAsset = await rootBundle.load('assets/sounds/sound.mp3');

    // 3. Create a new file in the temporary directory.
    final tempFile = File('${tempDir.path}/sound.mp3');

    // 4. Write the asset data to the temporary file.
    await tempFile.writeAsBytes(audioAsset.buffer.asUint8List());

    // 5. Prepare the player with the path of the temporary file.
    await playerController.preparePlayer(path: tempFile.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("now playing".tr()), centerTitle: true),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(color: color),
              child: image,
            ),
            Text(title),
            Text(auth),
            AudioFileWaveforms(
              size: Size(300, 50),
              playerController: playerController,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    playerController.seekTo(0);
                  },
                  icon: Icon(Icons.skip_previous),
                ),
                AnimatedBuilder(
                  // The AnimatedBuilder listens to the playerController for any changes.
                  animation: playerController,
                  builder: (context, child) {
                    // This builder function runs every time the playerController's state changes.
                    final isPlaying = playerController.playerState.isPlaying;
                    return IconButton(
                      onPressed: () {
                        // The onPressed logic is simpler now. No setState needed here.
                        if (isPlaying) {
                          playerController.pausePlayer();
                        } else {
                          // It's good practice to specify the finish mode.
                          playerController.startPlayer();
                        }
                      },
                      icon: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 40,
                      ),
                    );
                  },
                  child: Icon(
                    playerController.playerState.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    playerController.pausePlayer();
                  },
                  icon: Icon(Icons.skip_next),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
