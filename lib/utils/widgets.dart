import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditTextView extends StatelessWidget {
  const EditTextView({
    super.key,
    required this.hintText,
    required this.controller,
  });
  final String hintText;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCBD5E0), width: 1.5.w),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        
        controller: controller,
        keyboardType: TextInputType.emailAddress,
        style: TextStyle(fontSize: 15.sp, color: Colors.black87),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: const Color(0xFFA0AEC0), fontSize: 14.sp),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class GenderDropdown extends StatefulWidget {
  const GenderDropdown({super.key});

  @override
  State<GenderDropdown> createState() => _GenderDropdownState();
}

class _GenderDropdownState extends State<GenderDropdown> {
  String? _selectedGender;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedGender,
          hint: Text(
            'Gender',
            style: TextStyle(fontSize: 16.sp, color: Colors.black54),
          ),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: const [
            DropdownMenuItem(value: 'Male', child: Text('Male')),
            DropdownMenuItem(value: 'Female', child: Text('Female')),
          ],
          onChanged: (value) {
            setState(() {
              _selectedGender = value;
            });
          },
        ),
      ),
    );
  }
}

class TextfieldWithIcon extends StatefulWidget {
  const TextfieldWithIcon({super.key, required String hintText, required TextEditingController controller});

  @override
  State<TextfieldWithIcon> createState() => _TextfieldWithIconState();
}

class _TextfieldWithIconState extends State<TextfieldWithIcon> {
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCBD5E0), width: 1.5.w),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: _passwordController,
        obscureText: _obscurePassword,
        style: TextStyle(fontSize: 15.sp, color: Colors.black87),
        decoration: InputDecoration(
          hintText: 'Password',
          hintStyle: TextStyle(color: const Color(0xFFA0AEC0), fontSize: 14.sp),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          border: InputBorder.none,
          suffixIcon: IconButton(
            onPressed: () {
              setState(() => _obscurePassword = !_obscurePassword);
            },
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: const Color(0xFF718096),
              size: 22.w,
            ),
          ),
        ),
      ),
    );
  }
}
class AppInput extends StatelessWidget {
  const AppInput({super.key ,required this.controller, required this.hintText});


  final TextEditingController controller;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
                  controller: controller,
                  
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(fontSize: 15.sp, color: Colors.black87),
                  decoration: InputDecoration(
                   hintText: hintText,
                    hintStyle: TextStyle(color: const Color(0xFFA0AEC0), fontSize: 14.sp),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    border: InputBorder.none,
                  ),
                );
  }
}

