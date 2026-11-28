// Problem: child is red. Fix it with a switch this time.
// Fix:
//
// switch (weather) {
//   case Weather.sunny:
//     ...
//   case Weather.cloudy:
//     ...
// }

import 'package:flutter/material.dart';

enum Weather { sunny, cloudy, rainy }

class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    Icon icon;
    
    switch(weather) {
      case Weather.sunny:
        icon = Icon(Icons.wb_sunny);
        break;
      case Weather.cloudy:
        icon = Icon(Icons.cloud);
        break;
      case Weather.rainy:
        icon = Icon(Icons.umbrella);
        break;
    }
    return Center(child: icon);
  }
}
