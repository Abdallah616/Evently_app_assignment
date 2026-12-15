import 'package:flutter/material.dart';

extension PaddingExt on Widget {
  Widget setHorizontalPadding(
    BuildContext context,
    double value, {
    enableMediaQuery = true,
  }) {
    final mediaQuery = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: enableMediaQuery ? mediaQuery.size.width * value : value,
      ),
      child: this,
    );
  }

  Widget setVerticalPadding(
    BuildContext context,
    double value, {
    enableMediaQuery = true,
  }) {
    final mediaQuery = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: enableMediaQuery ? mediaQuery.size.height * value : value,
      ),
      child: this,
    );
  }

  Widget setHorizontalPaddingAndVertical(
    BuildContext context,
    double horizontalValue,
    double verticalValue, {
    enableMediaQuery = true,
  }) {
    final mediaQuery = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: enableMediaQuery
            ? mediaQuery.size.width * horizontalValue
            : horizontalValue,
        vertical: enableMediaQuery
            ? mediaQuery.size.height * verticalValue
            : verticalValue,
      ),
      child: this,
    );
  }

  Widget setAllPadding(
    BuildContext context,
    double value, {
    enableMediaQuery = true,
  }) {
    final mediaQuery = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.all(
        enableMediaQuery ? mediaQuery.size.width * value : value,
      ),
      child: this,
    );
  }

  Widget setOnlyPadding(
    BuildContext context, [
    double leftValue = 0,
    double rightValue = 0,
    double topValue = 0,
    double bottomValue = 0,
    enableMediaQuery = true,
  ]) {
    final mediaQuery = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: enableMediaQuery ? mediaQuery.size.width * leftValue : leftValue,
        right: enableMediaQuery
            ? mediaQuery.size.width * rightValue
            : rightValue,
        top: enableMediaQuery ? mediaQuery.size.height * topValue : topValue,
        bottom: enableMediaQuery
            ? mediaQuery.size.height * bottomValue
            : bottomValue,
      ),
      child: this,
    );
  }
}
