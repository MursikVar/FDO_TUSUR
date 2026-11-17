import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class Bubble {
  const Bubble(
      {required this.title, required this.icon, required this.onPress, this.is24 = true});

  final String icon;
  final bool is24;
  final Function()? onPress;
  final String title;
}

class BubbleMenu extends StatelessWidget {
  const BubbleMenu(this.item, {Key? key}) : super(key: key);

  final Bubble item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: item.onPress,
      child: Container(
        height: 40.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.w),
          color: ProjectColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 4.w,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(item.icon, width: item.is24 ? 24.w : 25.w, height: item.is24 ? 24.w : 20.w, color: ProjectColors.blue,),
            SizedBox(
              width: 10.w,
            ),
            ProjectText(
              text: item.title,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}

class _DefaultHeroTag {
  const _DefaultHeroTag();

  @override
  String toString() => '<default FloatingMenuButton tag>';
}

class FloatingMenuButton extends AnimatedWidget {
  const FloatingMenuButton({
    required this.items,
    required this.onPress,
    required this.backgroundColor,
    required Animation animation,
    this.icon,
  }) : super(listenable: animation);

  final List<Bubble> items;
  final Function()? onPress;
  final Widget? icon;
  final Color backgroundColor;

  get _animation => listenable;

  Widget buildItem(BuildContext context, int index) {
    final screenWidth = MediaQuery.of(context).size.width;

    TextDirection textDirection =
        Directionality.of(context);

    double animationDirection = textDirection == TextDirection.ltr ? -1 : 1;

    final transform = Matrix4.translationValues(
      animationDirection *
          (screenWidth - _animation.value * screenWidth) *
          ((items.length - index) / 4),
      0.0,
      0.0,
    );

    return Align(
      alignment: textDirection == TextDirection.ltr
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Transform(
        transform: transform,
        child: Opacity(
          opacity: _animation.value,
          child: BubbleMenu(items[index]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        IgnorePointer(
          ignoring: _animation.value == 0,
          child: ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => SizedBox(height: 8.0),
            padding: EdgeInsets.symmetric(vertical: 4),
            itemCount: items.length,
            itemBuilder: buildItem,
          ),
        ),
        GestureDetector(
          onTap: onPress,
          behavior: HitTestBehavior.translucent,
          child: Container(
            width: 60.w,
            height: 60.w,
            decoration: const BoxDecoration(
              color: ProjectColors.blue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: icon,
            ),
          ),
        ),
        // FloatingActionButton(
        //   heroTag: const _DefaultHeroTag(),
        //   backgroundColor: backgroundColor,
        //   child: icon,
        //   onPressed: onPress,
        // ),
      ],
    );
  }
}
