import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tranqulity/utils/widgets.dart';

class SignupView extends StatefulWidget {
  SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _ageController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  File? selectedImage;

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("click image"), duration: Duration(seconds: 2)),
    );
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 19.0.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GestureDetector(
                  onTap: pickImage,
                  child: selectedImage == null
                      ? Image.asset(
                          'assets/images/addpic.png',
                          width: 163.w,
                          height: 153.h,
                        )
                      : Image.file(
                          selectedImage!,
                          width: 163.w,
                          height: 153.h,
                          fit: BoxFit.cover,
                        ),
                ),
                SizedBox(height: 8.h),
                EditTextView(hintText: 'name', controller: _nameController),
                SizedBox(height: 8.h),
                EditTextView(hintText: 'email', controller: _emailController),
                SizedBox(height: 8.h),
                EditTextView(hintText: 'age', controller: _ageController),
                SizedBox(height: 8.h),
                GenderDropdown(),
                SizedBox(height: 8.h),
                TextfieldWithIcon(
                  hintText: 'password',
                  controller: _passwordController,
                ),
                SizedBox(height: 8.h),
                TextfieldWithIcon(
                  hintText: 'confirm password',
                  controller: _confirmPasswordController,
                ),
                SizedBox(height: 10.h),
                SizedBox(
                  width: double.infinity,
                  height: 55.h,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B4332),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(fontSize: 16.sp, color: Colors.black54),
                    ),
                    SizedBox(width: 5.w),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: const Color(0xFF1B4332),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
