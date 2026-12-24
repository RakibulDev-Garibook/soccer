import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key, this.appBarHeight = 0});

  final double appBarHeight;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
        child: Row(
          children: [
            Row(
              children: [
                SvgPicture.asset("assets/logo.svg",height: 30,),
                SizedBox(width: 4,),
                Text("Socker",style: SockerTextStyle.title.copyWith(color: Colors.white,fontSize: 30),)
              ],
            ),
            Spacer(),
            SvgPicture.asset("assets/search.svg",height: 32,),
            SizedBox(width: 8),
            SvgPicture.asset("assets/notification.svg",height: 32,),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + appBarHeight);
}
