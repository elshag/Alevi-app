import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppDimensions {
  const AppDimensions._();

  // Animation durations
  static const animationDuration = Duration(milliseconds: 300);
  static const fastAnimationDuration = Duration(milliseconds: 150);

  // Search
  static const int searchMinQueryLength = 3;
  static const searchDebounceDuration = Duration(milliseconds: 500);

  // Border radius
  static const double borderRadius0px = 0;
  static const double borderRadius2px = 2;
  static const double borderRadius4px = 4;
  static const double borderRadius6px = 6;
  static const double borderRadius8px = 8;
  static const double borderRadius10px = 10;
  static const double borderRadius12px = 12;
  static const double borderRadius14px = 14;
  static const double borderRadius16px = 16;
  static const double borderRadius20px = 20;
  static const double borderRadius22px = 22;
  static const double borderRadius24px = 24;
  static const double borderRadius32px = 32;
  static const double borderRadius48px = 48;
  static const double borderRadius50px = 50;
  static const double borderRadius60px = 60;
  static const double borderRadius80px = 80;
  static const double borderRadius88px = 88;
  static const double borderRadius360px = 360;

  // Spacing
  static const double spacing0px = 0;
  static const double spacing1px = 1;
  static const double spacing2px = 2;
  static const double spacing3px = 3;
  static const double spacing4px = 4;
  static const double spacing5px = 5;
  static const double spacing6px = 6;
  static const double spacing7px = 7;
  static const double spacing8px = 8;
  static const double spacing9px = 9;
  static const double spacing10px = 10;
  static const double spacing11px = 11;
  static const double spacing12px = 12;
  static const double spacing13px = 13;
  static const double spacing14px = 14;
  static const double spacing15px = 15;
  static const double spacing16px = 16;
  static const double spacing18px = 18;
  static const double spacing19px = 19;
  static const double spacing20px = 20;
  static const double spacing22px = 22;
  static const double spacing24px = 24;
  static const double spacing26px = 26;
  static const double spacing28px = 28;
  static const double spacing30px = 30;
  static const double spacing32px = 32;
  static const double spacing34px = 34;
  static const double spacing36px = 36;
  static const double spacing40px = 40;
  static const double spacing42px = 42;
  static const double spacing44px = 44;
  static const double spacing48px = 48;
  static const double spacing50px = 50;
  static const double spacing52px = 52;
  static const double spacing54px = 54;
  static const double spacing56px = 56;
  static const double spacing60px = 60;
  static const double spacing64px = 64;
  static const double spacing72px = 72;
  static const double spacing80px = 80;
  static const double spacing82px = 82;
  static const double spacing88px = 88;
  static const double spacing90px = 90;
  static const double spacing94px = 94;
  static const double spacing96px = 96;
  static const double spacing100px = 100;
  static const double spacing104px = 104;
  static const double spacing120px = 120;
  static const double spacing160px = 160;
  static const double spacing200px = 200;
  static const double spacing220px = 220;
  static const double spacing240px = 240;
  static const double spacing280px = 280;
  static const double spacing300px = 300;
  static const double spacing320px = 320;
  static const double spacing400px = 400;
  static const double spacing420px = 420;

  // Heights
  static const bottomNavBarHeight = 88.0;
  static const miniPlayerHeight = 60.0;
  static const miniVideoPlayerHeight = 166.0;
  static const hotelDetailMapHeight = 137.0;

  // Scroll
  static const double infiniteScrollDelta = 200.0;

  // Font sizes
  static const double smallBtnFontSize = 12;
  static const double bigBtnFontSize = 15;
  static const double tourSubtitleFontSize = 10;

  // Text max lines
  static const int maxLines6 = 6;

  // Banner sizes
  static const bannerArrowSize = 32.0;
  static const bannerDockedSize = 40.0;

  // Image widget
  static const double imageErrorSmallSizeThreshold = 200;

  // Overlay
  static const int overlayOpacity = (255 * 40) ~/ 100;

  static const gap0px = Gap(spacing0px);
  static const gap1px = Gap(spacing1px);
  static const gap2px = Gap(spacing2px);
  static const gap3px = Gap(spacing3px);
  static const gap4px = Gap(spacing4px);
  static const gap5px = Gap(spacing5px);
  static const gap6px = Gap(spacing6px);
  static const gap7px = Gap(spacing7px);
  static const gap8px = Gap(spacing8px);
  static const gap9px = Gap(spacing9px);
  static const gap10px = Gap(spacing10px);
  static const gap11px = Gap(spacing11px);
  static const gap12px = Gap(spacing12px);
  static const gap13px = Gap(spacing13px);
  static const gap14px = Gap(spacing14px);
  static const gap15px = Gap(spacing15px);
  static const gap16px = Gap(spacing16px);
  static const gap18px = Gap(spacing18px);
  static const gap20px = Gap(spacing20px);
  static const gap22px = Gap(spacing22px);
  static const gap24px = Gap(spacing24px);
  static const gap26px = Gap(spacing26px);
  static const gap28px = Gap(spacing28px);
  static const gap30px = Gap(spacing30px);
  static const gap32px = Gap(spacing32px);
  static const gap36px = Gap(spacing36px);
  static const gap40px = Gap(spacing40px);
  static const gap42px = Gap(spacing42px);
  static const gap44px = Gap(spacing44px);
  static const gap48px = Gap(spacing48px);
  static const gap50px = Gap(spacing50px);
  static const gap52px = Gap(spacing52px);
  static const gap54px = Gap(spacing54px);
  static const gap56px = Gap(spacing56px);
  static const gap60px = Gap(spacing60px);
  static const gap64px = Gap(spacing64px);
  static const gap72px = Gap(spacing72px);
  static const gap80px = Gap(spacing80px);
  static const gap82px = Gap(spacing82px);
  static const gap88px = Gap(spacing88px);
  static const gap90px = Gap(spacing90px);
  static const gap94px = Gap(spacing94px);
  static const gap96px = Gap(spacing96px);
  static const gap100px = Gap(spacing100px);
  static const gap120px = Gap(spacing120px);
  static const gap160px = Gap(spacing160px);
  static const gap200px = Gap(spacing200px);
  static const gap220px = Gap(spacing220px);
  static const gap240px = Gap(spacing240px);
  static const gap280px = Gap(spacing280px);
  static const gap320px = Gap(spacing320px);

  static const sliverGap0px = SliverGap(spacing0px);
  static const sliverGap1px = SliverGap(spacing1px);
  static const sliverGap2px = SliverGap(spacing2px);
  static const sliverGap3px = SliverGap(spacing3px);
  static const sliverGap4px = SliverGap(spacing4px);
  static const sliverGap5px = SliverGap(spacing5px);
  static const sliverGap6px = SliverGap(spacing6px);
  static const sliverGap7px = SliverGap(spacing7px);
  static const sliverGap8px = SliverGap(spacing8px);
  static const sliverGap9px = SliverGap(spacing9px);
  static const sliverGap10px = SliverGap(spacing10px);
  static const sliverGap11px = SliverGap(spacing11px);
  static const sliverGap12px = SliverGap(spacing12px);
  static const sliverGap13px = SliverGap(spacing13px);
  static const sliverGap14px = SliverGap(spacing14px);
  static const sliverGap15px = SliverGap(spacing15px);
  static const sliverGap16px = SliverGap(spacing16px);
  static const sliverGap18px = SliverGap(spacing18px);
  static const sliverGap20px = SliverGap(spacing20px);
  static const sliverGap22px = SliverGap(spacing22px);
  static const sliverGap24px = SliverGap(spacing24px);
  static const sliverGap26px = SliverGap(spacing26px);
  static const sliverGap28px = SliverGap(spacing28px);
  static const sliverGap30px = SliverGap(spacing30px);
  static const sliverGap32px = SliverGap(spacing32px);
  static const sliverGap36px = SliverGap(spacing36px);
  static const sliverGap40px = SliverGap(spacing40px);
  static const sliverGap42px = SliverGap(spacing42px);
  static const sliverGap44px = SliverGap(spacing44px);
  static const sliverGap48px = SliverGap(spacing48px);
  static const sliverGap50px = SliverGap(spacing50px);
  static const sliverGap52px = SliverGap(spacing52px);
  static const sliverGap54px = SliverGap(spacing54px);
  static const sliverGap56px = SliverGap(spacing56px);
  static const sliverGap60px = SliverGap(spacing60px);
  static const sliverGap64px = SliverGap(spacing64px);
  static const sliverGap72px = SliverGap(spacing72px);
  static const sliverGap80px = SliverGap(spacing80px);
  static const sliverGap88px = SliverGap(spacing88px);
  static const sliverGap90px = SliverGap(spacing90px);
  static const sliverGap94px = SliverGap(spacing94px);
  static const sliverGap96px = SliverGap(spacing96px);
  static const sliverGap100px = SliverGap(spacing100px);
  static const sliverGap82px = SliverGap(spacing82px);
  static const sliverGap120px = SliverGap(spacing120px);
  static const sliverGap160px = SliverGap(spacing160px);
  static const sliverGap200px = SliverGap(spacing200px);
  static const sliverGap220px = SliverGap(spacing220px);
  static const sliverGap240px = SliverGap(spacing240px);
  static const sliverGap280px = SliverGap(spacing280px);
  static const sliverGap320px = SliverGap(spacing320px);

  static const double iconSizeSmall = 16;

  static const double iconSizeSmallPlus = 18;

  static const double iconSizeMedium = 20;

  static const double iconSizeMediumSmall = 18;
  static const double iconSizeLargeSmall = 28;
  static const double iconSizeLarge = 24;
  static const double iconSizeLargePlus = 26;
  static const double iconSizeXLarge = 32;
  static const double iconSizeXXLarge = 40;
  static const double iconSizeXXXLarge = 50;

  static const double iconSizeXSmall = 12;

  static const double iconSizeXSmallPlus = 13;

  static const double iconSizeXSmallRegular = 14;

  static const double iconSizeXXSmall = 6;

  static const double imageSize48px = 48;

  static const double imageSize140px = 140;

  static const padding0px = EdgeInsets.all(spacing0px);
  static const padding1px = EdgeInsets.all(spacing1px);
  static const padding2px = EdgeInsets.all(spacing2px);
  static const padding3px = EdgeInsets.all(spacing3px);
  static const padding4px = EdgeInsets.all(spacing4px);
  static const padding5px = EdgeInsets.all(spacing5px);
  static const padding6px = EdgeInsets.all(spacing6px);
  static const padding7px = EdgeInsets.all(spacing7px);
  static const padding8px = EdgeInsets.all(spacing8px);
  static const padding9px = EdgeInsets.all(spacing9px);
  static const padding10px = EdgeInsets.all(spacing10px);
  static const padding11px = EdgeInsets.all(spacing11px);
  static const padding12px = EdgeInsets.all(spacing12px);
  static const padding13px = EdgeInsets.all(spacing13px);
  static const padding14px = EdgeInsets.all(spacing14px);
  static const padding15px = EdgeInsets.all(spacing15px);
  static const padding16px = EdgeInsets.all(spacing16px);
  static const padding18px = EdgeInsets.all(spacing18px);
  static const padding20px = EdgeInsets.all(spacing20px);
  static const padding22px = EdgeInsets.all(spacing22px);
  static const padding24px = EdgeInsets.all(spacing24px);
  static const padding26px = EdgeInsets.all(spacing26px);
  static const padding28px = EdgeInsets.all(spacing28px);
  static const padding30px = EdgeInsets.all(spacing30px);
  static const padding32px = EdgeInsets.all(spacing32px);
  static const padding36px = EdgeInsets.all(spacing36px);
  static const padding40px = EdgeInsets.all(spacing40px);
  static const padding42px = EdgeInsets.all(spacing42px);
  static const padding44px = EdgeInsets.all(spacing44px);
  static const padding48px = EdgeInsets.all(spacing48px);
  static const padding50px = EdgeInsets.all(spacing50px);
  static const padding52px = EdgeInsets.all(spacing52px);
  static const padding54px = EdgeInsets.all(spacing54px);
  static const padding56px = EdgeInsets.all(spacing56px);
  static const padding60px = EdgeInsets.all(spacing60px);
  static const padding64px = EdgeInsets.all(spacing64px);
  static const padding72px = EdgeInsets.all(spacing72px);
  static const padding80px = EdgeInsets.all(spacing80px);
  static const padding82px = EdgeInsets.all(spacing82px);
  static const padding88px = EdgeInsets.all(spacing88px);
  static const padding90px = EdgeInsets.all(spacing90px);
  static const padding94px = EdgeInsets.all(spacing94px);
  static const padding96px = EdgeInsets.all(spacing96px);
  static const padding100px = EdgeInsets.all(spacing100px);
  static const padding120px = EdgeInsets.all(spacing120px);
  static const padding160px = EdgeInsets.all(spacing160px);
  static const padding200px = EdgeInsets.all(spacing200px);
  static const padding220px = EdgeInsets.all(spacing220px);
  static const padding240px = EdgeInsets.all(spacing240px);
  static const padding280px = EdgeInsets.all(spacing280px);
  static const padding320px = EdgeInsets.all(spacing320px);

  static const paddingHorizontal0px = EdgeInsets.symmetric(
    horizontal: spacing0px,
  );
  static const paddingHorizontal2px = EdgeInsets.symmetric(
    horizontal: spacing2px,
  );
  static const paddingHorizontal4px = EdgeInsets.symmetric(
    horizontal: spacing4px,
  );
  static const paddingHorizontal6px = EdgeInsets.symmetric(
    horizontal: spacing6px,
  );
  static const paddingHorizontal8px = EdgeInsets.symmetric(
    horizontal: spacing8px,
  );
  static const paddingHorizontal10px = EdgeInsets.symmetric(
    horizontal: spacing10px,
  );
  static const paddingHorizontal12px = EdgeInsets.symmetric(
    horizontal: spacing12px,
  );
  static const paddingHorizontal14px = EdgeInsets.symmetric(
    horizontal: spacing14px,
  );
  static const paddingHorizontal16px = EdgeInsets.symmetric(
    horizontal: spacing16px,
  );
  static const paddingHorizontal18px = EdgeInsets.symmetric(
    horizontal: spacing18px,
  );
  static const paddingHorizontal20px = EdgeInsets.symmetric(
    horizontal: spacing20px,
  );
  static const paddingHorizontal24px = EdgeInsets.symmetric(
    horizontal: spacing24px,
  );
  static const paddingHorizontal26px = EdgeInsets.symmetric(
    horizontal: spacing26px,
  );
  static const paddingHorizontal28px = EdgeInsets.symmetric(
    horizontal: spacing28px,
  );
  static const paddingHorizontal32px = EdgeInsets.symmetric(
    horizontal: spacing32px,
  );
  static const paddingHorizontal40px = EdgeInsets.symmetric(
    horizontal: spacing40px,
  );
  static const paddingHorizontal48px = EdgeInsets.symmetric(
    horizontal: spacing48px,
  );
  static const paddingHorizontal64px = EdgeInsets.symmetric(
    horizontal: spacing64px,
  );

  static const paddingVertical0px = EdgeInsets.symmetric(vertical: spacing0px);
  static const paddingVertical2px = EdgeInsets.symmetric(vertical: spacing2px);
  static const paddingVertical4px = EdgeInsets.symmetric(vertical: spacing4px);
  static const paddingVertical6px = EdgeInsets.symmetric(vertical: spacing6px);
  static const paddingVertical8px = EdgeInsets.symmetric(vertical: spacing8px);
  static const paddingVertical10px = EdgeInsets.symmetric(
    vertical: spacing10px,
  );
  static const paddingVertical11px = EdgeInsets.symmetric(
    vertical: spacing11px,
  );
  static const paddingVertical12px = EdgeInsets.symmetric(
    vertical: spacing12px,
  );
  static const paddingVertical14px = EdgeInsets.symmetric(
    vertical: spacing14px,
  );
  static const paddingVertical16px = EdgeInsets.symmetric(
    vertical: spacing16px,
  );
  static const paddingVertical18px = EdgeInsets.symmetric(
    vertical: spacing18px,
  );
  static const paddingVertical20px = EdgeInsets.symmetric(
    vertical: spacing20px,
  );
  static const paddingVertical24px = EdgeInsets.symmetric(
    vertical: spacing24px,
  );
  static const paddingVertical26px = EdgeInsets.symmetric(
    vertical: spacing26px,
  );
  static const paddingVertical28px = EdgeInsets.symmetric(
    vertical: spacing28px,
  );
  static const paddingVertical32px = EdgeInsets.symmetric(
    vertical: spacing32px,
  );
  static const paddingVertical40px = EdgeInsets.symmetric(
    vertical: spacing40px,
  );
  static const paddingVertical48px = EdgeInsets.symmetric(
    vertical: spacing48px,
  );
  static const paddingVertical64px = EdgeInsets.symmetric(
    vertical: spacing64px,
  );

  static const paddingTop0px = EdgeInsets.only(top: spacing0px);
  static const paddingTop4px = EdgeInsets.only(top: spacing4px);
  static const paddingTop8px = EdgeInsets.only(top: spacing8px);
  static const paddingTop12px = EdgeInsets.only(top: spacing12px);
  static const paddingTop16px = EdgeInsets.only(top: spacing16px);
  static const paddingTop20px = EdgeInsets.only(top: spacing20px);
  static const paddingTop24px = EdgeInsets.only(top: spacing24px);
  static const paddingTop32px = EdgeInsets.only(top: spacing32px);
  static const paddingTop40px = EdgeInsets.only(top: spacing40px);
  static const paddingTop48px = EdgeInsets.only(top: spacing48px);
  static const paddingTop64px = EdgeInsets.only(top: spacing64px);

  static const paddingRight0px = EdgeInsets.only(right: spacing0px);
  static const paddingRight4px = EdgeInsets.only(right: spacing4px);
  static const paddingRight7px = EdgeInsets.only(left: spacing7px);
  static const paddingRight8px = EdgeInsets.only(right: spacing8px);
  static const paddingRight12px = EdgeInsets.only(right: spacing12px);
  static const paddingRight16px = EdgeInsets.only(right: spacing16px);
  static const paddingRight20px = EdgeInsets.only(right: spacing20px);
  static const paddingRight24px = EdgeInsets.only(right: spacing24px);
  static const paddingRight32px = EdgeInsets.only(right: spacing32px);
  static const paddingRight40px = EdgeInsets.only(right: spacing40px);
  static const paddingRight48px = EdgeInsets.only(right: spacing48px);
  static const paddingRight64px = EdgeInsets.only(right: spacing64px);

  static const paddingBottom0px = EdgeInsets.only(bottom: spacing0px);
  static const paddingBottom4px = EdgeInsets.only(bottom: spacing4px);
  static const paddingBottom8px = EdgeInsets.only(bottom: spacing8px);
  static const paddingBottom12px = EdgeInsets.only(bottom: spacing12px);
  static const paddingBottom16px = EdgeInsets.only(bottom: spacing16px);
  static const paddingBottom20px = EdgeInsets.only(bottom: spacing20px);
  static const paddingBottom24px = EdgeInsets.only(bottom: spacing24px);
  static const paddingBottom32px = EdgeInsets.only(bottom: spacing32px);
  static const paddingBottom40px = EdgeInsets.only(bottom: spacing40px);
  static const paddingBottom48px = EdgeInsets.only(bottom: spacing48px);
  static const paddingBottom64px = EdgeInsets.only(bottom: spacing64px);
  static const paddingBottom82px = EdgeInsets.only(bottom: spacing82px);
  static const paddingBottom160px = EdgeInsets.only(bottom: spacing160px);

  static const paddingLeft0px = EdgeInsets.only(left: spacing0px);
  static const paddingLeft4px = EdgeInsets.only(left: spacing4px);
  static const paddingLeft7px = EdgeInsets.only(left: spacing7px);
  static const paddingLeft8px = EdgeInsets.only(left: spacing8px);
  static const paddingLeft12px = EdgeInsets.only(left: spacing12px);
  static const paddingLeft16px = EdgeInsets.only(left: spacing16px);
  static const paddingLeft20px = EdgeInsets.only(left: spacing20px);
  static const paddingLeft24px = EdgeInsets.only(left: spacing24px);
  static const paddingLeft32px = EdgeInsets.only(left: spacing32px);
  static const paddingLeft40px = EdgeInsets.only(left: spacing40px);
  static const paddingLeft48px = EdgeInsets.only(left: spacing48px);
  static const paddingLeft64px = EdgeInsets.only(left: spacing64px);

  static const paddingTopBottom4px = EdgeInsets.only(
    top: spacing4px,
    bottom: spacing4px,
  );
  static const paddingTopBottom8px = EdgeInsets.only(
    top: spacing8px,
    bottom: spacing8px,
  );
  static const paddingTopBottom12px = EdgeInsets.only(
    top: spacing12px,
    bottom: spacing12px,
  );
  static const paddingTopBottom16px = EdgeInsets.only(
    top: spacing16px,
    bottom: spacing16px,
  );
  static const paddingTopBottom20px = EdgeInsets.only(
    top: spacing20px,
    bottom: spacing20px,
  );
  static const paddingTopBottom24px = EdgeInsets.only(
    top: spacing24px,
    bottom: spacing24px,
  );
  static const paddingTopBottom32px = EdgeInsets.only(
    top: spacing32px,
    bottom: spacing32px,
  );

  static const paddingLeftRight4px = EdgeInsets.only(
    left: spacing4px,
    right: spacing4px,
  );
  static const paddingLeftRight8px = EdgeInsets.only(
    left: spacing8px,
    right: spacing8px,
  );
  static const paddingLeftRight12px = EdgeInsets.only(
    left: spacing12px,
    right: spacing12px,
  );
  static const paddingLeftRight16px = EdgeInsets.only(
    left: spacing16px,
    right: spacing16px,
  );
  static const paddingLeftRight20px = EdgeInsets.only(
    left: spacing20px,
    right: spacing20px,
  );
  static const paddingLeftRight24px = EdgeInsets.only(
    left: spacing24px,
    right: spacing24px,
  );
  static const paddingLeftRight32px = EdgeInsets.only(
    left: spacing32px,
    right: spacing32px,
  );

  static const paddingTopLeft4px = EdgeInsets.only(
    top: spacing4px,
    left: spacing4px,
  );
  static const paddingTopLeft8px = EdgeInsets.only(
    top: spacing8px,
    left: spacing8px,
  );
  static const paddingTopLeft12px = EdgeInsets.only(
    top: spacing12px,
    left: spacing12px,
  );
  static const paddingTopLeft16px = EdgeInsets.only(
    top: spacing16px,
    left: spacing16px,
  );
  static const paddingTopLeft20px = EdgeInsets.only(
    top: spacing20px,
    left: spacing20px,
  );
  static const paddingTopLeft24px = EdgeInsets.only(
    top: spacing24px,
    left: spacing24px,
  );

  static const paddingTopRight4px = EdgeInsets.only(
    top: spacing4px,
    right: spacing4px,
  );
  static const paddingTopRight8px = EdgeInsets.only(
    top: spacing8px,
    right: spacing8px,
  );
  static const paddingTopRight12px = EdgeInsets.only(
    top: spacing12px,
    right: spacing12px,
  );
  static const paddingTopRight16px = EdgeInsets.only(
    top: spacing16px,
    right: spacing16px,
  );
  static const paddingTopRight20px = EdgeInsets.only(
    top: spacing20px,
    right: spacing20px,
  );
  static const paddingTopRight24px = EdgeInsets.only(
    top: spacing24px,
    right: spacing24px,
  );

  static const paddingBottomLeft4px = EdgeInsets.only(
    bottom: spacing4px,
    left: spacing4px,
  );
  static const paddingBottomLeft8px = EdgeInsets.only(
    bottom: spacing8px,
    left: spacing8px,
  );
  static const paddingBottomLeft12px = EdgeInsets.only(
    bottom: spacing12px,
    left: spacing12px,
  );
  static const paddingBottomLeft16px = EdgeInsets.only(
    bottom: spacing16px,
    left: spacing16px,
  );
  static const paddingBottomLeft20px = EdgeInsets.only(
    bottom: spacing20px,
    left: spacing20px,
  );
  static const paddingBottomLeft24px = EdgeInsets.only(
    bottom: spacing24px,
    left: spacing24px,
  );

  static const paddingBottomRight4px = EdgeInsets.only(
    bottom: spacing4px,
    right: spacing4px,
  );
  static const paddingBottomRight8px = EdgeInsets.only(
    bottom: spacing8px,
    right: spacing8px,
  );
  static const paddingBottomRight12px = EdgeInsets.only(
    bottom: spacing12px,
    right: spacing12px,
  );
  static const paddingBottomRight16px = EdgeInsets.only(
    bottom: spacing16px,
    right: spacing16px,
  );
  static const paddingBottomRight20px = EdgeInsets.only(
    bottom: spacing20px,
    right: spacing20px,
  );
  static const paddingBottomRight24px = EdgeInsets.only(
    bottom: spacing24px,
    right: spacing24px,
  );

  static const paddingTopLeftRight4px = EdgeInsets.only(
    top: spacing4px,
    left: spacing4px,
    right: spacing4px,
  );
  static const paddingTopLeftRight8px = EdgeInsets.only(
    top: spacing8px,
    left: spacing8px,
    right: spacing8px,
  );
  static const paddingTopLeftRight12px = EdgeInsets.only(
    top: spacing12px,
    left: spacing12px,
    right: spacing12px,
  );
  static const paddingTopLeftRight16px = EdgeInsets.only(
    top: spacing16px,
    left: spacing16px,
    right: spacing16px,
  );
  static const paddingTopLeftRight20px = EdgeInsets.only(
    top: spacing20px,
    left: spacing20px,
    right: spacing20px,
  );
  static const paddingTopLeftRight24px = EdgeInsets.only(
    top: spacing24px,
    left: spacing24px,
    right: spacing24px,
  );

  static const paddingTopBottomLeft4px = EdgeInsets.only(
    top: spacing4px,
    bottom: spacing4px,
    left: spacing4px,
  );
  static const paddingTopBottomLeft8px = EdgeInsets.only(
    top: spacing8px,
    bottom: spacing8px,
    left: spacing8px,
  );
  static const paddingTopBottomLeft12px = EdgeInsets.only(
    top: spacing12px,
    bottom: spacing12px,
    left: spacing12px,
  );
  static const paddingTopBottomLeft16px = EdgeInsets.only(
    top: spacing16px,
    bottom: spacing16px,
    left: spacing16px,
  );
  static const paddingTopBottomLeft20px = EdgeInsets.only(
    top: spacing20px,
    bottom: spacing20px,
    left: spacing20px,
  );
  static const paddingTopBottomLeft24px = EdgeInsets.only(
    top: spacing24px,
    bottom: spacing24px,
    left: spacing24px,
  );

  static const paddingTopBottomRight4px = EdgeInsets.only(
    top: spacing4px,
    bottom: spacing4px,
    right: spacing4px,
  );
  static const paddingTopBottomRight8px = EdgeInsets.only(
    top: spacing8px,
    bottom: spacing8px,
    right: spacing8px,
  );
  static const paddingTopBottomRight12px = EdgeInsets.only(
    top: spacing12px,
    bottom: spacing12px,
    right: spacing12px,
  );
  static const paddingTopBottomRight16px = EdgeInsets.only(
    top: spacing16px,
    bottom: spacing16px,
    right: spacing16px,
  );
  static const paddingTopBottomRight20px = EdgeInsets.only(
    top: spacing20px,
    bottom: spacing20px,
    right: spacing20px,
  );
  static const paddingTopBottomRight24px = EdgeInsets.only(
    top: spacing24px,
    bottom: spacing24px,
    right: spacing24px,
  );

  static const paddingBottomLeftRight4px = EdgeInsets.only(
    bottom: spacing4px,
    left: spacing4px,
    right: spacing4px,
  );
  static const paddingBottomLeftRight8px = EdgeInsets.only(
    bottom: spacing8px,
    left: spacing8px,
    right: spacing8px,
  );
  static const paddingBottomLeftRight12px = EdgeInsets.only(
    bottom: spacing12px,
    left: spacing12px,
    right: spacing12px,
  );
  static const paddingBottomLeftRight16px = EdgeInsets.only(
    bottom: spacing16px,
    left: spacing16px,
    right: spacing16px,
  );
  static const paddingBottomLeftRight20px = EdgeInsets.only(
    bottom: spacing20px,
    left: spacing20px,
    right: spacing20px,
  );
  static const paddingBottomLeftRight24px = EdgeInsets.only(
    bottom: spacing24px,
    left: spacing24px,
    right: spacing24px,
  );

  static EdgeInsets paddingLTRB({
    required double left,
    required double top,
    required double right,
    required double bottom,
  }) => EdgeInsets.fromLTRB(left, top, right, bottom);

  static const double buttonBorderRadius = 12.0;
  static const double buttonBorderWidth = 1.0;
  static const double progressIndicatorStrokeWidth = 2.0;
  static const double shadowBlurRadius = 32.0;
  static const Offset shadowOffset = Offset(0, 4);
  static const double dividerWidth = 1.0;

  static const smallButtonPadding = EdgeInsets.symmetric(
    horizontal: spacing14px,
  );
  static const buttonPaddingH12 = EdgeInsets.symmetric(horizontal: spacing12px);
  static const buttonPaddingH16 = EdgeInsets.symmetric(horizontal: spacing16px);
  static const buttonPaddingH20 = EdgeInsets.symmetric(horizontal: spacing20px);
  static const buttonPaddingH24 = EdgeInsets.symmetric(horizontal: spacing24px);

  static const double buttonIconSize14 = 14.0;
  static const double buttonIconSize16 = 16.0;
  static const double buttonIconSize18 = 18.0;
  static const double buttonIconSize20 = 20.0;

  static const double spacing121px = 121;

  // Dialog dimensions
  static const double dialogWidth = 300.0;
  static const double dialogButtonBorderRadius = 25.0;
  static const double dialogBorderWidth = 1.5;
  static const double dialogBlurSigma = 20.0;

  // Opacity values
  static const double opacity30 = 0.3;
  static const double opacity50 = 0.5;
  static const double opacity60 = 0.6;
}
