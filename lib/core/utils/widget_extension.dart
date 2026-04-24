import 'package:alevi/core/utils/constants/app_dimensions.dart';
import 'package:flutter/material.dart';

extension WidgetModifier on Widget {
  Widget paddingAll([double value = AppDimensions.spacing24px]) {
    return Padding(padding: EdgeInsets.all(value), child: this);
  }

  Widget paddingHorizontal([double value = AppDimensions.spacing24px]) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: value),
      child: this,
    );
  }

  Widget paddingVertical([double value = AppDimensions.spacing12px]) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: value),
      child: this,
    );
  }

  Widget paddingSymmetric({
    double vertical = AppDimensions.spacing12px,
    double horizontal = AppDimensions.spacing24px,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: vertical, horizontal: horizontal),
      child: this,
    );
  }

  Widget paddingOnly({
    double top = 0,
    double right = 0,
    double bottom = 0,
    double left = 0,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        top: top,
        right: right,
        bottom: bottom,
        left: left,
      ),
      child: this,
    );
  }

  Widget expandedHorizontally() {
    return Row(children: [Expanded(child: this)]);
  }

  Widget toSliverBox() {
    return SliverToBoxAdapter(child: this);
  }
}

extension WidgetListExtension on List<Widget> {
  List<Widget> intersperse(Widget separator) {
    return expand(
      (widget) =>
          indexOf(widget) == length - 1 ? [widget] : [widget, separator],
    ).toList();
  }
}
