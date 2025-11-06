import 'package:auwi_styles/Herramientas/colores.dart';
import 'package:flutter/material.dart';

enum EnumMaterialText { huge, title, subtitle, body, caption, error }

class CustomText extends StatefulWidget {
  final String text;
  final TextAlign? textAlign;
  final EnumMaterialText type;
  final bool? isBold;
  final bool? isFlexible;
  final Color? color;
  final TextOverflow? textOverflow;
  final int? maxLines;
  final bool hasLineThrough;
  const CustomText.rawType(this.text,
      {super.key,
      required this.type,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.maxLines,
      this.hasLineThrough = false});
  const CustomText(this.text,
      {super.key,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.maxLines,
      this.hasLineThrough = false})
      : type = EnumMaterialText.body;
  const CustomText.huge(this.text,
      {super.key,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.maxLines,
      this.hasLineThrough = false})
      : type = EnumMaterialText.huge;
  const CustomText.title(this.text,
      {super.key,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.maxLines,
      this.hasLineThrough = false})
      : type = EnumMaterialText.title;
  const CustomText.subtitle(this.text,
      {super.key,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.maxLines,
      this.hasLineThrough = false})
      : type = EnumMaterialText.subtitle;
  const CustomText.caption(this.text,
      {super.key,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.maxLines,
      this.hasLineThrough = false})
      : type = EnumMaterialText.caption;
  const CustomText.error(this.text,
      {super.key,
      this.textAlign,
      this.isBold,
      this.color,
      this.textOverflow,
      this.isFlexible,
      this.hasLineThrough = false})
      : type = EnumMaterialText.error,
        maxLines = null;

  @override
  State<CustomText> createState() => _CustomTextState();
}

class _CustomTextState extends State<CustomText> {
  @override
  Widget build(BuildContext context) {
    final textWidget = Text(
      widget.text,
      overflow: widget.textOverflow,
      maxLines: widget.maxLines,
      textAlign: widget.textAlign ?? TextAlign.start,
      style: style,
    );
    return widget.isFlexible == true
        ? Flexible(
            fit: FlexFit.loose,
            child: textWidget,
          )
        : textWidget;
  }

  TextStyle get style {
    final fontWeight = widget.isBold == null
        ? null
        : widget.isBold!
            ? FontWeight.bold
            : FontWeight.normal;
    return TextStyle(
        fontSize: _getSize,
        fontWeight: fontWeight ?? _getWeight,
        decoration: widget.hasLineThrough ? TextDecoration.lineThrough : null,
        color: widget.color ?? _getColor);
  }

  double get _getSize => switch (widget.type) {
        EnumMaterialText.huge => 32,
        EnumMaterialText.title => 20,
        EnumMaterialText.subtitle => 16,
        EnumMaterialText.body => 12,
        EnumMaterialText.error => 11,
        EnumMaterialText.caption => 10,
      };

  FontWeight? get _getWeight => switch (widget.type) {
        EnumMaterialText.huge => FontWeight.w500,
        EnumMaterialText.title => FontWeight.w500,
        EnumMaterialText.subtitle => FontWeight.w500,
        EnumMaterialText.body => FontWeight.w400,
        EnumMaterialText.error => FontWeight.w600,
        EnumMaterialText.caption => FontWeight.w400,
      };

  Color? get _getColor => widget.type == EnumMaterialText.error
      ? Colores.errorColor
      : Colores.textos;
}
