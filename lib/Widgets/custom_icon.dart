import 'package:auwi_styles/Herramientas/colores.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum EnumIconSize {
  small,
  original,
  medium,
  big,
  giant;

  double get value {
    switch (this) {
      case small:
        return 16;
      case original:
        return 24;
      case medium:
        return 32;
      case big:
        return 48;
      case giant:
        return 64;
    }
  }
}

class CustomIcon extends Icon {
  final EnumIconSize _size;
  final Function()? onPressed;
  final bool enabled;
  const CustomIcon.rawType(super.icon,
      {super.key,
      super.color,
      required EnumIconSize size,
      this.onPressed,
      this.enabled = true})
      : _size = size;
  const CustomIcon.small(super.icon, {super.key, super.color})
      : _size = EnumIconSize.small,
        onPressed = null,
        enabled = true;
  const CustomIcon(super.icon, {super.key, super.color})
      : _size = EnumIconSize.original,
        onPressed = null,
        enabled = true;
  const CustomIcon.medium(super.icon, {super.key, super.color})
      : _size = EnumIconSize.medium,
        onPressed = null,
        enabled = true;
  const CustomIcon.big(super.icon, {super.key, super.color})
      : _size = EnumIconSize.big,
        onPressed = null,
        enabled = true;
  const CustomIcon.giant(super.icon, {super.key, super.color})
      : _size = EnumIconSize.giant,
        onPressed = null,
        enabled = true;
  const CustomIcon.button(super.icon,
      {super.key, super.color, this.onPressed, this.enabled = true})
      : _size = EnumIconSize.original;

  @override
  Widget build(BuildContext context) {
    var icon2 = Icon(
      icon,
      size: _size.value,
      fill: 1,
      color: color ?? Colores.grisPrimario,
    );
    if (onPressed == null) return icon2;
    return AnimatedOpacity(
      duration: 200.milliseconds,
      opacity: enabled ? 1 : 0.5,
      child: IgnorePointer(
        ignoring: !enabled,
        child: IconButton(
          padding: onPressed == null ? EdgeInsets.zero : null,
          icon: icon2,
          onPressed: onPressed,
        ),
      ),
    );
  }
}
