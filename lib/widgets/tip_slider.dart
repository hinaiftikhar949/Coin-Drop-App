import 'package:flutter/material.dart';

class TipSlider extends StatelessWidget {
  const TipSlider({
    super.key,
    required double tipPercentage,
    required this.onChanged
  }) : _tipPercentage = tipPercentage;

  final double _tipPercentage;
  final ValueChanged<double>onChanged;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
    valueIndicatorColor: const Color(0xFFE9397D), 
    valueIndicatorShape: PaddleSliderValueIndicatorShape(),
  ),
      child: Slider(value: _tipPercentage, 
      onChanged:onChanged,
       // setState(() {
       //       _tipPercentage = value;      
       //           });
        min:0,
      max: 0.5,
      label:'${(_tipPercentage*100).round()}%' , 
      divisions: 5, ),
    );
    
  }
}
