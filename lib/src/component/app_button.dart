import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wedding/src/component/custom_loader.dart';

enum IconPosition { right, left }

enum _ButtonType { fill, border, text, icon }

class AppButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final EdgeInsets padding;
  final bool expands;
  final bool disabled;
  final bool isIcon;
  final IconPosition iconPosition;
  final TextStyle? labelStyle;
  final double? radius;
  final bool loading;

  const AppButton._({
    this.onPressed,
    required this.label,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.icon,
    this.padding = const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
    this.expands = true,
    this.disabled = false,
    this.iconPosition = IconPosition.left,
    this.isIcon = false,
    this.labelStyle,
    this.loading = false,
    this.radius,
    required _ButtonType type,
    super.key,
  });

  factory AppButton.fill({
    required String label,
    VoidCallback? onPressed,
    Color? backgroundColor,
    Color? foregroundColor,
    EdgeInsets padding = const EdgeInsets.symmetric(
      vertical: 18,
      horizontal: 24,
    ),
    bool expands = true,
    bool disabled = false,
    Widget? icon,
    IconPosition iconPosition = IconPosition.left,
    TextStyle? labelStyle,
    double? radius,
    bool loading = false,
    Key? key,
  }) {
    return AppButton._(
      key: key,
      type: _ButtonType.fill,
      label: label,
      onPressed: onPressed,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      padding: padding,
      expands: expands,
      disabled: disabled,
      icon: icon,
      iconPosition: iconPosition,
      labelStyle: labelStyle,
      radius: radius,
      loading: loading,
    );
  }

  factory AppButton.border({
    required String label,
    VoidCallback? onPressed,
    Color? foregroundColor,
    Color? borderColor,
    EdgeInsets padding = const EdgeInsets.symmetric(
      vertical: 18,
      horizontal: 24,
    ),
    bool expands = true,
    bool disabled = false,
    Widget? icon,
    IconPosition iconPosition = IconPosition.left,
    TextStyle? labelStyle,
    double? radius,
    bool loading = false,
    Key? key,
  }) {
    return AppButton._(
      key: key,
      type: _ButtonType.border,
      label: label,
      onPressed: onPressed,
      backgroundColor: Colors.transparent,
      foregroundColor: foregroundColor,
      borderColor: borderColor,
      padding: padding,
      expands: expands,
      icon: icon,
      disabled: disabled,
      iconPosition: iconPosition,
      labelStyle: labelStyle,
      radius: radius,
      loading: loading,
    );
  }

  factory AppButton.text({
    required String label,
    VoidCallback? onPressed,
    Color backgroundColor = Colors.transparent,
    Color? foregroundColor,
    EdgeInsets padding = const EdgeInsets.symmetric(
      vertical: 18,
      horizontal: 24,
    ),
    bool expands = false,
    bool disabled = false,
    Widget? icon,
    IconPosition iconPosition = IconPosition.left,
    TextStyle? labelStyle,
    bool loading = false,
    Key? key,
  }) {
    return AppButton._(
      type: _ButtonType.text,
      key: key,
      label: label,
      onPressed: onPressed,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      padding: padding,
      expands: expands,
      disabled: disabled,
      icon: icon,
      iconPosition: iconPosition,
      labelStyle: labelStyle,
      loading: loading,
    );
  }

  factory AppButton.icon({
    required Widget icon,
    VoidCallback? onPressed,
    Color backgroundColor = Colors.white,
    Color? borderColor,
    EdgeInsets padding = const EdgeInsets.symmetric(
      vertical: 10,
      horizontal: 10,
    ),
    bool expands = true,
    bool disabled = false,
    bool loading = false,
    Key? key,
  }) {
    return AppButton._(
      key: key,
      type: _ButtonType.icon,
      label: '',
      onPressed: onPressed,
      backgroundColor: backgroundColor,
      foregroundColor: Colors.transparent,
      padding: padding,
      expands: expands,
      disabled: disabled,
      icon: icon,
      borderColor: borderColor,
      loading: loading,
      isIcon: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isIcon) {
      return InkWell(
        onTap: disabled ? null : onPressed,
        borderRadius: BorderRadius.circular(4.spMin),
        child: Container(
          padding: padding,
          constraints: BoxConstraints(minHeight: 42.spMin, minWidth: 42.spMin),
          decoration: ShapeDecoration(
            color: backgroundColor,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: borderColor ?? Colors.transparent,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(4.spMin),
            ),
          ),
          alignment: Alignment.center,
          child: icon,
        ),
      );
    }

    return SizedBox(
      width: expands ? double.maxFinite : null,
      child: ElevatedButton(
        onPressed: (disabled || loading) ? null : onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8.spMin,
          children: <Widget>[
            if (loading) ...[
              CustomLoader.circular(radius: 8),
            ] else ...[
              if (icon != null && iconPosition == IconPosition.left) icon!,

              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),

              if (icon != null && iconPosition == IconPosition.right) icon!,
            ],
          ],
        ),
      ),
    );
  }
}
