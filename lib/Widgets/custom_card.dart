import 'package:auwi_styles/auwi_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final BorderRadius? borderRadius;
  final double elevation;
  final double disabledOpacity;
  final Color? color;
  final void Function()? onTap;
  final void Function()? onDoubleTap;
  final void Function()? onLongPress;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool notification;
  final bool enabled;
  const CustomCard(
      {super.key,
      required this.child,
      this.color,
      this.notification = false,
      this.elevation = 0,
      this.disabledOpacity = 0.5,
      this.borderRadius,
      this.onTap,
      this.onDoubleTap,
      this.padding,
      this.margin,
      this.onLongPress,
      this.enabled = true});

  ///Mostly used in cases you don't actually want a card, but instead
  ///you need to convert any object into a button
  const CustomCard.invisible(
      {super.key,
      required this.child,
      this.notification = false,
      this.onTap,
      this.onDoubleTap,
      this.disabledOpacity = 0.5,
      this.onLongPress,
      this.borderRadius = BorderRadius.zero,
      this.enabled = true})
      : padding = EdgeInsets.zero,
        margin = EdgeInsets.zero,
        elevation = 0,
        color = Colors.transparent;
  const CustomCard.noPadding(
      {super.key,
      required this.child,
      this.notification = false,
      this.onTap,
      this.onDoubleTap,
      this.color,
      this.elevation = 0,
      this.disabledOpacity = 0.5,
      this.borderRadius,
      this.onLongPress,
      this.margin,
      this.enabled = true})
      : padding = EdgeInsets.zero;
  CustomCard.listRounded({
    super.key,
    required this.child,
    required bool isFirst,
    required bool isLast,
    this.color,
    this.notification = false,
    this.disabledOpacity = 0.5,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.padding = EdgeInsets.zero,
    this.margin = const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
    this.enabled = true,
  })  : elevation = 0,
        borderRadius = _getBorder(isFirst, isLast);
  CustomCard.circle({
    super.key,
    required this.child,
    this.color,
    this.notification = false,
    this.elevation = 0,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.disabledOpacity = 0.5,
    this.padding,
    this.margin,
    this.enabled = true,
  }) : borderRadius = BorderRadius.circular(200);

  static BorderRadius _getBorder(bool isFirst, bool isLast) {
    const radius = Radius.circular(15);
    const smallRadius = Radius.circular(3);
    if (isFirst && isLast) {
      return const BorderRadius.all(radius);
    } else if (isFirst) {
      return const BorderRadius.only(
          topLeft: radius,
          topRight: radius,
          bottomRight: smallRadius,
          bottomLeft: smallRadius);
    } else if (isLast) {
      return const BorderRadius.only(
          bottomLeft: radius,
          bottomRight: radius,
          topRight: smallRadius,
          topLeft: smallRadius);
    } else {
      return const BorderRadius.all(smallRadius);
    }
  }

  @override
  Widget build(BuildContext context) {
    final clr = color ?? Colors.white;
    return Stack(
      children: [
        IgnorePointer(
          ignoring: !enabled,
          child: AnimatedOpacity(
            duration: 200.milliseconds,
            opacity: enabled ? 1 : disabledOpacity,
            child: Card(
                color: clr,
                surfaceTintColor: clr,
                clipBehavior: Clip.antiAlias,
                elevation: elevation,
                margin: margin,
                shape: RoundedRectangleBorder(
                    borderRadius: borderRadius ?? BorderRadius.circular(10)),
                child: InkWell(
                  onTap: onTap,
                  onDoubleTap: onDoubleTap,
                  onLongPress: onLongPress,
                  child: Padding(
                    padding: padding ?? const EdgeInsets.all(10),
                    child: child,
                  ),
                )),
          ),
        ),
        if (notification && enabled)
          Positioned(
              left: 5,
              top: 5,
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Colores.colorPrimarioDark),
              )),
      ],
    );
  }
}
