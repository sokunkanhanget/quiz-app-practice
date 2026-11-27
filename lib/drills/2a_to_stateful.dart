// Problem: the Like button must add 1 like, but this widget can't change.
//          Make it stateful, by hand (no Ctrl/Cmd+.).
// Fix:
//
// Stateful = something on this screen changes while it is shown.
//
// The fields stay in the widget. In the State, read them with widget.
//   title  ->  widget.title
//
// A value that changes: a variable in the State,
// changed inside setState(() { ... }).

import 'package:flutter/material.dart';

class LikeCounter extends StatefulWidget {
  const LikeCounter({super.key, required this.label});

  final String label;

  @override
  State<LikeCounter> createState() => _LikeCounterState();
}

class _LikeCounterState extends State<LikeCounter> {
  int like =0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('${widget.label}: $like likes'),
        ElevatedButton(
          onPressed: () {
            setState(() {
              like++;
            });
          },
          child: const Text('Like'),
        ),
      ],
    );
  }
}
