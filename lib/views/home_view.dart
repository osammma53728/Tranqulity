import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tranqulity/core/ui/bottom_nav_widgits.dart';
import 'package:tranqulity/views/create_chat_view.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages =  [
    chatList(),
    Center(child: Text("Quotes Screen", style: TextStyle(fontSize: 24.sp))),
    ProfileView(),
  ];

  void onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton:  FloatingActionButton(
              onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => CreateChatView()));
              },
              backgroundColor: const Color(0xFF1B4332),
              child:  Image.asset('assets/images/floating.png', width: 24.w, height: 24.h),
            )
          ,
      body: pages[currentIndex],

      bottomNavigationBar: Container(
        height: 80.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: const BoxDecoration(
          color: Color(0xFF2F4F4F),
        
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            NavItem(
              icon: Icons.chat_bubble_outline,
              label: "Chats",
              index: 0,
              currentIndex: currentIndex,
              onTap: onTap,
            ),
            NavItem(
              icon: Icons.format_quote,
              label: "Quotes",
              index: 1,
              currentIndex: currentIndex,
              onTap: onTap,
            ),
            NavItem(
              icon: Icons.person_outline,
              label: "Profile",
              index: 2,
              currentIndex: currentIndex,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey,
            size: 26,
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
class chatList extends StatelessWidget {
  const chatList({super.key});

  @override
  Widget build(BuildContext context) {
    return   Center(child: Column(
        mainAxisSize: MainAxisSize.min,
      children: [ 
        Image.asset('assets/images/chat.png', width: 300.w, height: 300.h),
      
        Text("you don't have any chats yet", style: TextStyle(fontSize: 24.sp)),
      ],
    ));
  }
}