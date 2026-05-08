import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranqulity/utils/widgets.dart';

class ChangePasswordView extends StatelessWidget {
   ChangePasswordView({super.key});
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios)),
            ),
            Image.asset(
              'assets/images/changepassword.png',
              width: 200,
              height: 200,
            ),
            SizedBox(height: 20),
          TextfieldWithIcon(hintText: 'old password ', controller: _oldPasswordController),
            SizedBox(height: 10),
            TextfieldWithIcon(hintText: 'new password ', controller: _newPasswordController),
            SizedBox(height: 10),
            TextfieldWithIcon(hintText: 'confirm password ', controller: _confirmPasswordController),
            SizedBox(height: 30),
            


            
          ],
        ),
      )),
    );
  }
}