import 'package:flutter/material.dart';
import 'dart:async';

class TimerScreen extends StatefulWidget {
  const TimerScreen({Key? key}) : super(key: key);

  @override
  _TimerState createState() => _TimerState();
}

class _TimerState extends State<TimerScreen> {
  int _time = 30;
  Timer? timer;
  bool timerStarted = false;

  void startTimer() {
    setState(() {
      timerStarted = true;
      _time = 30;
    });
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_time > 0) {
          _time--;
        } else {
          timer.cancel();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Text("Remaining time: $_time seconds"),
          ElevatedButton(child: Text("Start Timer"), onPressed: startTimer),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
