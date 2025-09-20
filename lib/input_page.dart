import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'icon_container.dart';
import 'constants.dart';
import 'result_page.dart';
import 'calculator.dart';
//

enum Gender {
  male, female,
}
//

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Gender? selectedGender ;
  int height = 180;
  int weight = 60;
  int age = 18;
  //
  // Color maleCardColor = inactcac;
  // Color femaleCardColor = inactcac;
  //
  // //1 = male, 2 = female
  // void updateColor(Gender SelectedGender){
  //  //male card pressed
  //   if (SelectedGender == Gender.male){
  //     if (maleCardColor == inactcac){
  //       maleCardColor = actcac;
  //       femaleCardColor = inactcac;
  //     }else{
  //       maleCardColor = inactcac;
  //     }
  //
  //   }
  //
  // if (SelectedGender == Gender.female){
  //   if (femaleCardColor == inactcac){
  //     femaleCardColor = actcac;
  //     maleCardColor = inactcac;
  //   }else{
  //     femaleCardColor = inactcac;
  //   }
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI CALCULATOR'), centerTitle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Contcus(
                    onPress: (){
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                    colour: selectedGender == Gender.male ? kActiveCardColor : kInActiveCardColor,
                    cardCh: IcoCo(icon: FontAwesomeIcons.mars ,
                      label: 'MALE',
                    //iconColor: Color(0xFF32E1F1),
                    ),
                  ),
                ),
                Expanded(
                  child: Contcus(
                    onPress: (){
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                    colour: selectedGender == Gender.female ? kActiveCardColor : kInActiveCardColor,
                    cardCh: IcoCo(
                      icon: FontAwesomeIcons.venus,
                      label: 'FEMALE',
                    //iconColor: Color(0xFFF132D8),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(child: Contcus(
              colour: kInActiveCardColor,
              cardCh: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('HEIGHT',
                    style: kLabelTextStyle),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(height.toString(),
                          style: kNumberTextStyle,),
                        Text('cm',
                        style: kLabelTextStyle,),

                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: Colors.white,
                        inactiveTrackColor: Color(0xFF8D8E98),
                        thumbColor: Color(0xFFEB1555),
                        overlayColor: Color(0x29EB1555),
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 15.0),
                        overlayShape: RoundSliderOverlayShape(overlayRadius: 30.0),
                      ),
                      child: Slider(value: height.toDouble(),
                          min: 120.0,
                          max: 220.0,
                          onChanged: (double newValue){
                            setState(() {
                              height = newValue.round();
                            });
                          }),
                    ),



                  ]
              )

          )),
          Expanded(
            child: Row(
              children: [
                Expanded(child: Contcus(
                  colour: kInActiveCardColor,
                  cardCh: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('WEIGHT',
                        style: kLabelTextStyle,),
                      Text(weight.toString(),
                        style: kNumberTextStyle,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: (){
                                setState(() {
                                  weight--;
                                });
                              }
                              ),
                          // SizedBox.square(dimension: 10.0),
                          RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed:(){
                                setState(() {
                                  weight++;
                                });
                              } )
                        ],
                      ),
                    ]
                  )

                )),
                Expanded(child: Contcus(colour: kInActiveCardColor,
                cardCh: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:[
                    Text('AGE',
                      style: kLabelTextStyle,),
                    Text(age.toString(),
                      style: kNumberTextStyle,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RoundIconButton(
                            icon: FontAwesomeIcons.minus,
                            onPressed: (){
                              setState(() {
                                age--;
                              });
                            }
                        ),
                        // SizedBox.square(dimension: 10.0),
                        RoundIconButton(
                            icon: FontAwesomeIcons.plus,
                            onPressed:(){
                              setState(() {
                                age++;
                              });
                            } )
                      ],
                    ),
                  ],
                ),
                )),
              ],
            ),
          ),
          BottomBottom(
            buttonTitle: 'CALCULATE',
            onTap: () {
              CalculatorBrain calc = CalculatorBrain(height: height, weight: weight);
              print(calc.calculateBMI());
              print(calc.getResult());
              print(calc.getInterpretation());

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ResultPage(
                  bmiResult: calc.calculateBMI(),
                  resultText: calc.getResult(),
                  interpretation: calc.getInterpretation(),
                ),
              ),
            );
          },),
          // GestureDetector(
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) => ResultPage(),
          //       ),
          //     );
          //   },
          //   child: Container(
          //     color: kBottomContainerColour,
          //     margin: EdgeInsets.only(top: 10.0),
          //     padding: EdgeInsets.only(bottom: 20.0),
          //     width: double.infinity,
          //     height: kBottomContainerHeight,
          //     child: Center(child: Text('CALCULATE', style:kLargeButtonTextStyle)),
          //   ),
          // ),

        ],
      ),
    );
  }
}

