//import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  void playSound(int soundNumber) {
    final player = AudioPlayer();
    player.play(AssetSource('xylophone_s$soundNumber.wav'),
    );
  }
     Expanded buildKey (Color color, int soundNumber){
      return Expanded(
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor:color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero
            ),
            minimumSize: Size(double.infinity, 0)
          ),
          onPressed:(){
            playSound(soundNumber);
          },
          child: SizedBox(),),
      );

  }
  const XylophoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white10,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children:<Widget> [
              buildKey( Colors.red, 1),
              buildKey( Colors.orange, 2),
              buildKey( Colors.yellow, 3),
              buildKey( Colors.green, 4),
              buildKey( Colors.blue, 5),
              buildKey( Colors.indigo, 6),
              buildKey( Colors.purple, 7),
              buildKey( Colors.white, 8),

            ],
          ),
        ),
      ),
    );
  }
}



