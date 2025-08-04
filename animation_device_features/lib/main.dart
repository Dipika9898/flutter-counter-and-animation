import 'package:flutter/material.dart';
import 'animated_theme.dart';
import 'image_picker_screen.dart';
import 'login_screen.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Home(),
));



class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task 3')),
      body: Center(child: Text('Choose a feature')),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text('Theme Switcher'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AnimatedThemeSwitcher()),
              ),
            ),
            ListTile(
              title: Text('Image Picker'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ImagePickerScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

