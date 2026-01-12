import 'package:ecomapp/core/constainsts/my_colors.dart';
import 'package:ecomapp/providers/auth_provider.dart';
import 'package:ecomapp/router/route_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class Myappbar extends StatelessWidget {
  const Myappbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hello Welcome", style: TextStyle(fontSize: 14.sp)),
            Text(
              "Lets Login or Singup",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        InkWell(
          child: const CircleAvatar(
            backgroundImage: AssetImage("assets/graphics/common/avater.png"),
          ),
          onTap: () => showBottomSheet(
            context: context,
            builder: (context) => Container(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 24.0,
                  horizontal: 12.0,
                ),
                child: ElevatedButton(
                  onPressed: () async {
                    await Provider.of<AuthProvider>(
                      context,
                      listen: false,
                    ).logout();
                    context.goNamed(RouteNames.LOGIN);
                  },
                  child: Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyColors.primarycolor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
