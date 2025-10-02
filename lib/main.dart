import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ytip/providers/tipcalculatormodel.dart';
import 'package:ytip/widgets/billamount_field.dart';
import 'package:ytip/widgets/tip_slider.dart';
import 'package:ytip/widgets/toggletheme_button.dart';
import 'package:ytip/widgets/totalper_person.dart';
import 'package:ytip/widgets/totaltip.dart';
import 'package:ytip/providers/themeprovider.dart';



void main() {
  runApp(
     MultiProvider(
      providers: [
      ChangeNotifierProvider(create: (context)=>TipCalculatorModel(), 

      ),
      ChangeNotifierProvider(create: (context)=>ThemeProvider()

      ),
      ],
      child: const MyApp()) ,
  );
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
@override
 Widget build(BuildContext context) {
     final themeprovider=Provider.of<ThemeProvider>(context);
     return MaterialApp(
     title: 'CoinDrop',
     theme: themeprovider.currentTheme,

     home: const CoinDrop(),
    );
  }
}


class CoinDrop extends StatefulWidget {
  const CoinDrop({super.key});

 
@override
  State<CoinDrop> createState() => _CoinDropState();
}

class _CoinDropState extends State<CoinDrop> {
  @override
  Widget build(BuildContext context) {
        final model=Provider.of<TipCalculatorModel>(context);
        final themeprovider=Provider.of<ThemeProvider>(context);
        var theme = Theme.of(context);
        var style = Theme.of(context).textTheme.titleMedium!.copyWith(
        color: theme.colorScheme.onPrimary,
        fontWeight: FontWeight.bold,
        fontSize: 24

    );
    return Scaffold(
      appBar: AppBar(
     
      actions: [
        ToggleThemeButton(themeprovider: themeprovider)
      ],
       
        
        title:Text("CoinDrop",style: TextStyle(fontSize:28,fontWeight: FontWeight.bold),
      
        ),
       
           
        
      ),
      body:Padding(
        padding: const EdgeInsets.only(top:20),
        child: Column(
            
        crossAxisAlignment:CrossAxisAlignment.stretch,
        children: [
             TotalperPerson(style: style, total: model.totalperperson, theme: theme),
           
        
            //==FORM==
        
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: EdgeInsets.all(20),
              decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(width: 2,
                color: theme.colorScheme.primary
                ),  
              ) ,
              //Bill Amount Field
              child:Column(
                   children: [
                   BillAmountField(
                      billAmount: model.billTotal.toString(),
                      onChanged: (value) {
                      model.updateBillTotal(double.parse(value));
                      },
                    ),
        
        
                //Split section
        
               
            Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Text('Split',
            style:theme.textTheme.titleMedium),
            PersonCounter(
             theme:  theme,
                personCount:model.personCount,
                onIncrement: () {
                model.updatePersonCount(model.personCount+1);
             },
                onDecrement: (){
                if(model.personCount>1)
          {
                model.updatePersonCount(model.personCount-1);
          } 
          },
          ),
          ],
          ), 
        
                
        
                //Tip section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
          Text('Tip',
          style: theme.textTheme.titleMedium),
          Text('\$${(model.billTotal*model.tipPercentage).toStringAsFixed(2)}',
          style: theme.textTheme.titleMedium,)
            ],
          ),
          
        
                
                 //Slider Text
                Text('${(model.tipPercentage*100).round()}%'), 
                
                //Slider
                TipSlider(tipPercentage: model.tipPercentage, onChanged: (double value) { 
            model.updateTipPercentage(value);
            },) 
                      ],
                      
                    )
                    
                 ),
               ),
          ]
        ),
      )

      );
        
   
  }
}

                    
                  
                  
