import 'package:flutter/material.dart';

class TotalperPerson extends StatelessWidget {
  const TotalperPerson({
    super.key,
    required this.style,
    required this.total,
    required this.theme,
  });

  final TextStyle style;
  final double total;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
       padding:const EdgeInsets.all(20),
        decoration: BoxDecoration(
         color:Theme. of(context).colorScheme.inversePrimary,
         borderRadius: BorderRadius.circular(18)),
       child: Column(
        
         children: [
            
            Text("Total per Person",
            style:style,
           
            ),
            Text("${total.toStringAsFixed(2)}",
            style:style.copyWith(
             color: theme.colorScheme.onPrimary,
             fontSize: theme.textTheme.displaySmall!.fontSize
            ),
            ),
         ],
       ),
      
       ),
    );
  }
}