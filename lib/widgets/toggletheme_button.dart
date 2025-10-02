import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ytip/providers/themeprovider.dart';

class ToggleThemeButton extends StatelessWidget {
 const ToggleThemeButton({
    super.key, required this.themeprovider,
  
  });

  final ThemeProvider themeprovider;

  @override
  Widget build(BuildContext context) {
    final themeprovider=Provider.of<ThemeProvider>(context);
    return IconButton(onPressed:()=>themeprovider.toggleTheme(), 
    icon:themeprovider.isDarkMode? Icon(Icons.wb_sunny):
    Icon(Icons.nightlight_round));
  }
}