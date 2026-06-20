import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final double heightButton;
  final double widthButton;
  final VoidCallback? onPressed;
  final Color ButtonColor;
  final Color FontColor;

  const CustomButton({
    super.key,
    required this.textButton,
    required this.onPressed, 
    this.heightButton = 50,
    this.widthButton = double.infinity,
    this.ButtonColor = Colors.black,
    this.FontColor = Colors.white

  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightButton,
      width: widthButton,
      child: ElevatedButton(
        onPressed: onPressed, 
        style: ElevatedButton.styleFrom(
          backgroundColor: ButtonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          textButton,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: FontColor,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}