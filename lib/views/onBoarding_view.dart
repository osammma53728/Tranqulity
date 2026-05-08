import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranqulity/views/login_view.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  int currentIndex = 0;

    List<String> images = [
      'assets/images/mau.jpg',
      'assets/images/boarding2.jpg',
      'assets/images/boarding3.jpg',
    ];
    List<String> titles = [
      'Feel Free',
      'Ask For Anything',
      'Your Secert is Safe',
    ];
    List<String> descriptions = [
      'because Im the friendly chatbot here to assist you with anything you need.',
      'Im your friendly neighborhood chatbot ready to assist you with any questions or concerns.',
      'Our platform prioritizes your privacy and security',
    ];
    void onNextPressed() {
    if (currentIndex < images.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginView(),
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEDEDED),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(99.r),
            ),
            child: Image.asset(
              images[currentIndex],
              width: double.infinity,
              height: 444.h,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 20.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              titles[currentIndex],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 33.sp,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          
          Text(
            descriptions[currentIndex],
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 22.sp,
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if (currentIndex < images.length - 1)
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginView(),
                    ),
                  );
                },
                child: Text(
                  
                  'Skip',
                  style: TextStyle(
                          fontSize: 18.sp,)),
              ),
               Spacer(),
              InkWell(
            onTap: onNextPressed,
            child: ClipOval(
              child: Container(
                width: 55.w,
                height: 55.h,
                color: Color( 0xff284243), 
                child: Image.asset(
          'assets/images/arrowright2.png',
          fit: BoxFit.cover,
                ),
              ),
            ),
          )
          
            ])
              
            ],
          ),
        ),
      ));
  }
}