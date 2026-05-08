import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranqulity/views/chatbot.dart';

class CreateChatView extends StatelessWidget {
  const CreateChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 399.h,
              color: Color(0xFF28424326),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.arrow_back_ios),
                        ),
                    
                      ],
                    ),
                  ),
                  SizedBox(height: 33.h),
                  Image.asset(
                    'assets/images/chatbotpic.png',
                    width: 200.w,
                    height: 200.h,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'Hey!',
                    style: TextStyle(fontSize: 38.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'I\'m your personal assistant',
                    style: TextStyle(fontSize: 16.sp),
                  ),
              
                ],
                
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0.w),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Make New Chat',
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter the title of chat',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                        width: double.infinity,
                        height: 55.h,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Chatbot()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              0xFF1B4332,
                            ), 
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r), 
                            ),
                          ),
                          child: Text(
                            "Start Chat",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
);
  }
}