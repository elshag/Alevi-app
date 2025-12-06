import 'package:flutter/material.dart';

class Responsive {
  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < _mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= _mobileBreakpoint &&
      MediaQuery.of(context).size.width < _tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= _tabletBreakpoint;

  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Responsive padding
  static EdgeInsets padding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
    } else if (width < _tabletBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
    } else {
      return const EdgeInsets.symmetric(horizontal: 32, vertical: 20);
    }
  }

  static EdgeInsets horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 16);
    } else if (width < _tabletBreakpoint) {
      return const EdgeInsets.symmetric(horizontal: 24);
    } else {
      return const EdgeInsets.symmetric(horizontal: 32);
    }
  }

  static EdgeInsets verticalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return const EdgeInsets.symmetric(vertical: 12);
    } else if (width < _tabletBreakpoint) {
      return const EdgeInsets.symmetric(vertical: 16);
    } else {
      return const EdgeInsets.symmetric(vertical: 20);
    }
  }

  // Responsive font sizes
  static double fontSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return baseSize;
    } else if (width < _tabletBreakpoint) {
      return baseSize * 1.1;
    } else {
      return baseSize * 1.2;
    }
  }

  // Responsive spacing
  static double spacing(BuildContext context, double baseSpacing) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return baseSpacing;
    } else if (width < _tabletBreakpoint) {
      return baseSpacing * 1.2;
    } else {
      return baseSpacing * 1.5;
    }
  }

  // Responsive icon sizes
  static double iconSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return baseSize;
    } else if (width < _tabletBreakpoint) {
      return baseSize * 1.1;
    } else {
      return baseSize * 1.2;
    }
  }

  // Responsive container sizes
  static double containerWidth(BuildContext context, double baseWidth) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return width - (horizontalPadding(context).horizontal * 2);
    } else if (width < _tabletBreakpoint) {
      return baseWidth * 1.2;
    } else {
      return baseWidth * 1.5;
    }
  }

  // Max content width for tablets/desktop
  static double maxContentWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return double.infinity;
    } else if (width < _tabletBreakpoint) {
      return 600;
    } else {
      return 800;
    }
  }

  // Responsive border radius
  static double borderRadius(BuildContext context, double baseRadius) {
    final width = MediaQuery.of(context).size.width;
    if (width < _mobileBreakpoint) {
      return baseRadius;
    } else {
      return baseRadius * 1.1;
    }
  }
}
