import 'package:flutter/material.dart';

class AnimatedThemeSwitcher extends StatefulWidget {
  @override
  _AnimatedThemeSwitcherState createState() => _AnimatedThemeSwitcherState();
}

class _AnimatedThemeSwitcherState extends State<AnimatedThemeSwitcher> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Theme Switcher')),
      body: Center(
        child: AnimatedContainer(
          duration: Duration(seconds: 1),
          color: isDark ? Colors.black : Colors.white,
          width: 200,
          height: 200,
          child: Center(
            child: Text(
              'Tap to Switch Theme',
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.brightness_6),
        onPressed: () {
          setState(() {
            isDark = !isDark;
          });
        },
      ),
    );
  }
}
