import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({
    super.key,
    this.expandedHeight = kToolbarHeight,
    this.background,
    this.title,
    this.leading,
    this.pinned = true,
    this.floating = false,
    this.backgroundColor = Colors.indigo,
  });

  final double expandedHeight;
  final Widget? background;
  final Widget? title;
  final Widget? leading;
  final bool pinned;
  final bool floating;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: pinned,
      floating: floating,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor,
      surfaceTintColor: Colors.transparent,
      expandedHeight: expandedHeight,
      leading: leading,
      title:
          title ??
          Row(
            children: [
              SvgPicture.asset('assets/logo.svg', height: 28),
              const SizedBox(width: 6),
              Text(
                'Soccer',
                style: SockerTextStyle.title.copyWith(
                  color: Colors.white,
                  fontSize: 26,
                ),
              ),
            ],
          ),
      flexibleSpace: background != null
          ? FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: background,
            )
          : null,
    );
  }
}
