import 'package:bmia/result_page.dart';
import 'package:flutter/material.dart';
import 'constants.dart';



///icon&text

class IcoCo extends StatelessWidget {
  const IcoCo({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 90),

        SizedBox(height: 15.0),
        Text(label, style: kLabelTextStyle),
      ],
    );
  }
}

///color&container&card
class Contcus extends StatelessWidget {
  const Contcus({super.key, this.colour, this.cardCh, this.onPress});

  final Color? colour;
  final Widget? cardCh;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
        onPress,
      child: Container(
        decoration: BoxDecoration(
          color: colour,
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.all(15.0),
        child: cardCh,
      ),
    );
  }
}
/////
///round button



class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key,  required this.icon, required this.onPressed});
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
        onPressed: onPressed,
        elevation: 0.0,
        disabledElevation: 6.0,
        fillColor:Color(0xFF4C4F5E),
        constraints: BoxConstraints.tightFor(
          width: 56.0,
          height: 56.0,
        ),
        shape: CircleBorder(),
        child: Icon(icon)
    );
  }
}
///
/// bottom button

class BottomBottom extends StatelessWidget {
  //const BottomBottom({super.key});
  BottomBottom({super.key, required this.onTap, required this.buttonTitle});

  final VoidCallback onTap;
  final String buttonTitle;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: kBottomContainerColour,
        margin: EdgeInsets.only(top: 10.0),
        padding: EdgeInsets.only(bottom: 20.0),
        width: double.infinity,
        height: kBottomContainerHeight,
        child: Center(
          child: Text(
            buttonTitle,
            style: kLargeButtonTextStyle,
          ),
        ),
      ),
    );
  }
}