import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranqulity/views/onBoarding_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

  
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onboarding()),
      );
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [

            Container(
              width: 300.w,
              height: 300.h,
              decoration: BoxDecoration(
                color: Color(0xFFF2F3F4),
                shape: BoxShape.circle,
              ),
            ),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Tranquility",
                  style: TextStyle(
                    fontSize: 28.sp,
                    color: Color.fromARGB(255, 41, 48, 48),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Together Towards Tranquility",
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}