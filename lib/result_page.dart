import 'package:flutter/material.dart';
import 'constants.dart';
import 'icon_container.dart';
class ResultPage extends StatelessWidget {
  //const ResultPage({super.key});
  ResultPage({super.key, required this.bmiResult, required this.resultText, required this.interpretation});
  final String bmiResult;
  final String resultText;
  final String interpretation;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI CALCULATOR'),
        centerTitle: true,
        backgroundColor: Color(0xFF0A0E21),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15.0),
              alignment: Alignment.bottomLeft,
              child: Center(
                child: Text(
                  'Your Result',
                  style: kTitleTextStyle,
                ),
              ),
           ),
          ),
          Expanded(
            flex: 5,
            child: Contcus(colour: kActiveCardColor,
            cardCh: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(resultText,
                  style: kResultTextStyle,),
                Text(bmiResult,
                  style: KBMITextStyle,),
                Text(interpretation,
                  textAlign: TextAlign.center,
                  style: kBodyTextStyle,),
              ]
            )),
            //child: Contcus(cardCh: kActiveCardColor,)
          ),
          BottomBottom(
            buttonTitle: 'RE-CALCULATE',
            onTap: (){
              Navigator.pop(context);
            },
          )
        ],

      ),
      backgroundColor: Color(0xFF0A0E21),
    );

  }
}
