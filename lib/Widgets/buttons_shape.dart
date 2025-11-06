import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:auwi_styles/Herramientas/constantes.dart';

enum EnumTipoBoton { selected, primario, secundario, terciario, warning }

class ShapeButton extends StatefulWidget {
  final EnumTipoBoton _tipo;
  final ObjBotones parametros;
  final double? elevation;

  const ShapeButton.selected({
    super.key,
    required this.parametros,
    required bool selected,
  })  : _tipo = EnumTipoBoton.selected,
        elevation = selected ? 0 : 5;

  const ShapeButton.primario({
    super.key,
    required this.parametros,
    this.elevation,
  }) : _tipo = EnumTipoBoton.primario;

  const ShapeButton.secundario({
    super.key,
    required this.parametros,
    this.elevation,
  }) : _tipo = EnumTipoBoton.secundario;

  const ShapeButton.terciario({
    super.key,
    required this.parametros,
    this.elevation,
  }) : _tipo = EnumTipoBoton.terciario;
  const ShapeButton.warning({
    super.key,
    required this.parametros,
    this.elevation,
  }) : _tipo = EnumTipoBoton.warning;
  @override
  State<ShapeButton> createState() => _ShapeButtonState();
}

class _ShapeButtonState extends State<ShapeButton> {
  var contentVisible = true;
  late ThemeData theme;
  Color get textColor {
    switch (widget._tipo) {
      case EnumTipoBoton.selected:
        // TODO: Handle this case.
        throw UnimplementedError();
      case EnumTipoBoton.warning:
        return theme.colorScheme.errorContainer;
      case EnumTipoBoton.primario:
        return theme.cardColor;
      case EnumTipoBoton.secundario:
        return theme.colorScheme.onSecondary;
      case EnumTipoBoton.terciario:
        return theme.colorScheme.onTertiary;
    }
  }

  Color get background {
    switch (widget._tipo) {
      case EnumTipoBoton.selected:
        // TODO: Handle this case.
        throw UnimplementedError();
      case EnumTipoBoton.warning:
        return theme.colorScheme.onErrorContainer;
      case EnumTipoBoton.primario:
        return theme.primaryColor;
      case EnumTipoBoton.secundario:
        return theme.colorScheme.secondary;
      case EnumTipoBoton.terciario:
        return theme.colorScheme.tertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    theme = Theme.of(context);
    var ignoring = !(widget.parametros.enabled);
    return IgnorePointer(
      ignoring: ignoring,
      child: Opacity(
        opacity: ignoring ? 0.5 : 1,
        child: Card(
            elevation: widget.elevation,
            shape: RoundedRectangleBorder(
                borderRadius: widget.parametros.borderRadius ??
                    BorderRadius.circular(Styles.bordeFields)),
            color: background,
            surfaceTintColor: background,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onLongPress: widget.parametros.onLongPressed,
              onTap: widget.parametros.onPressed,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.parametros.icon != null)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            widget.parametros.icon,
                            color: textColor,
                            size: 20,
                          ),
                          const Gap(15)
                        ],
                      ),
                    Flexible(
                      child: Text(widget.parametros.text,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              overflow: TextOverflow.ellipsis,
                              color: textColor,
                              fontSize: checkSize,
                              fontWeight: FontWeight.w500,
                              wordSpacing: 2)),
                    )
                  ],
                ),
              ),
            )),
      ),
    );
  }

  double get checkSize {
    switch (widget.parametros.contentSize) {
      case ContentSize.small:
        return 14;
      case ContentSize.medium:
        return 16;
      case ContentSize.large:
        return 18;
    }
  }
}

enum ContentSize { small, medium, large }

class ObjBotones {
  final String text;
  final Function()? onPressed;
  final Function()? onLongPressed;
  final bool enabled;
  final IconData? icon;
  final BorderRadius? borderRadius;
  final MainAxisAlignment mainAxisAlignment;
  final ContentSize contentSize;

  ObjBotones(
      {required this.text,
      this.mainAxisAlignment = MainAxisAlignment.center,
      this.onPressed,
      this.onLongPressed,
      this.enabled = true,
      this.icon,
      this.contentSize = ContentSize.medium,
      this.borderRadius});
}
