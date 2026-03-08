import 'package:calculator/calcEngin.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main()
{
  runApp(MaterialApp(
    theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
        ),
      ),
    home: Calculator()
  ));
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = "0";
  String result = "0";
  CalcEngine engine = CalcEngine();

  void buttonPressed(String val)
  {
    setState((){
      display = engine.process(val);
      if (engine.currentState == ExpressionState.resultDisplaying)
        result = display;
    });
  }

  final numList = {
      "ro1": [ "7", "8", "9", "C", "AC"],
      "ro2": ["4", "5", "6", "+", "-"],
      "ro3": ["1", "2", "3", "×", "÷"],
      "ro4": ["0", ".", "00", "="]
    };

  @override
  Widget build(BuildContext context) {
    return (
      Scaffold(
        backgroundColor: const Color(0xFF222222),
        appBar: AppBar(
          title: const Text("Calculator", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Color(0xFF000000),
        ),
        body: Column(
          children: [
            Expanded(
              child:  Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        TextField(
                          controller: TextEditingController(text: display),
                          textAlign: TextAlign.end,
                          readOnly: true, 
                          decoration: InputDecoration(
                              border: InputBorder.none, 
                              hintText: "0", 
                              hintStyle: TextStyle(color: Colors.white),
                              contentPadding: EdgeInsets.fromLTRB(0, 0, 15, 0)
                          ),
                          style: TextStyle(fontSize: 28, color: Colors.white),
                        ),
                        TextField( 
                          controller: TextEditingController(text: result),
                          textAlign: TextAlign.end,
                          readOnly: true, 
                          decoration: InputDecoration(
                              border: InputBorder.none, 
                              hintText: "0", 
                              hintStyle: TextStyle(color: Colors.white),
                              contentPadding: EdgeInsets.fromLTRB(0, 0, 15, 0)
                          ),
                          style: TextStyle(fontSize: 28, color: Colors.white),
                        ),
                      ]
                    )
                  )
                ]
              )
            ), // display
            Expanded(
              child: Container(
                color: const Color(0xFFD2D2D2), 
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for(final c in numList["ro1"]!)
                          ...{
                              Expanded(child: AspectRatio(aspectRatio: 1, child: ElevatedButton(child: Text(c), onPressed: () => buttonPressed(c)))),
                            }
                        ]
                      )
                    ),
          
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for(final c in numList["ro2"]!)
                          ...{
                              Expanded(child: AspectRatio(aspectRatio: 1, child: ElevatedButton(child: Text(c), onPressed: () => buttonPressed(c)))),
                            }
                        ]
                      )
                    ),
          
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for(final c in numList["ro3"]!)
                          ...{
                              Expanded(child: AspectRatio(aspectRatio: 1, child: ElevatedButton(child: Text(c), onPressed: () => buttonPressed(c)))),
                            }
                        ]
                      )
                    ),
          
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for(final c in numList["ro4"]!)
                          ...{
                                if (c != "=")
                                  Expanded(flex : 1, child: AspectRatio(aspectRatio: 1, child: ElevatedButton(child: Text(c), onPressed: () => buttonPressed(c))))
                                else
                                  Expanded(flex : 2, child: AspectRatio(aspectRatio: 1, child: ElevatedButton(style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(const Color(0xFFFFC400))), child: Text(c), onPressed: () => buttonPressed(c))))
                            }
                        ]
                      )
                    ),
                  ]
                )
              )
          )     
          ]
        )
      )
    );
  }
}