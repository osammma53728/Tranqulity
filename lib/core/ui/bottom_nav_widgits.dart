import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranqulity/utils/widgets.dart';
import 'package:tranqulity/views/change_password_view.dart';

class ProfileView extends StatelessWidget {
   ProfileView({super.key});
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(17.0.w),
          child: Column(
            children:  [
              Align(
                alignment: Alignment.centerLeft,
                child:Row(
                  children: [
                    Icon(Icons.menu),
                    SizedBox(width: 10.w),
                    Text(
                      'Edit Profile',
                      style: TextStyle(
                      
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
            Stack(
          clipBehavior: Clip.none, 
          children: [
            CircleAvatar(
              radius: 70.r,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
                
            Positioned(
              bottom: -10.h, 
              right: -10.w, 
              child: CircleAvatar(
                radius: 25.r,
                backgroundColor: Colors.white, 
                child: CircleAvatar(
                  radius: 22.r,
                  backgroundImage: AssetImage('assets/images/editprofile.png'),
                ),
              ),
            ),
          ],
                ),
              SizedBox(height: 15.h),
              EditTextView(hintText: "Name", controller: _nameController),
              SizedBox(height: 15.h),
              EditTextView(hintText: "Email", controller: _emailController),
              SizedBox(height: 15.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: EditTextView(hintText: 'age', controller: _ageController))
                  ,
                    SizedBox(width: 20.w),
                  Expanded(child: GenderDropdown())
                ],

              ),
                
                SizedBox(height: 15.h),

              SizedBox(
                    width: double.infinity,
                    height: 55.h,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          0xFF1B4332,
                        ), 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r), 
                        ),
                      ),
                      child: Text(
                        "Save",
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
                    
                    children: [
                    
                      Text(
                        "Change Password",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: const Color(0xFF1B4332),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(child: SizedBox(width: 0)),
                      IconButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordView()));
                      }, icon: Icon(Icons.edit, size: 16.w, color: const Color(0xFF1B4332))),
                    ],
                  )
            ],
          ),
        )),
    );
      
          
  }
}