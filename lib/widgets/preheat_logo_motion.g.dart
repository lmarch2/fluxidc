// 由 tool/gen_splash_motion.dart 根据 tool/splash_motion/logo_motion.json 生成，勿手改。
// 修改动画请改规格文件后执行 `mise r splash-motion`。

import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';

import 'preheat_logo_motion.dart';

/// 描线动画总时长
const Duration logoMotionDuration = Duration(milliseconds: 1000);

/// 规格基准 logo 边长（逻辑像素），与原生启动屏 logo 等大
const double logoMotionLogoSize = 108.0;

/// 基准 logo 边长下的描线宽度（逻辑像素），随 logo 尺寸等比缩放
const double logoMotionStrokeWidth = 2.5;

const Cubic logoMotionStrokeCurve = Cubic(0.645, 0.045, 0.355, 1.0);
const Cubic logoMotionFillCurve = Cubic(0.42, 0.0, 0.58, 1.0);
const Cubic logoMotionStrokeFadeCurve = Cubic(0.0, 0.0, 0.58, 1.0);

/// 描线整体淡出区间（占总时长比例）
const double logoMotionStrokeFadeStart = 0.84;
const double logoMotionStrokeFadeEnd = 1.0;

/// 启动页底色，与原生启动屏同值
const Color logoMotionBackgroundLight = Color(0xFFF8F9FF);
const Color logoMotionBackgroundDark = Color(0xFF111418);

/// 描线颜色（品牌色，不随主题变化）
const Color logoMotionStrokeLight = Color(0xFF1C1C1E);
const Color logoMotionStrokeDark = Color(0xFFF0F0F3);

final LogoMotionSpec classicLogoMotion = LogoMotionSpec(
  viewBox: const Rect.fromLTWH(0, 0, 1024, 1024),
  bodyCenter: const Offset(512, 512),
  bodyRadius: 480.0,
  shapes: [
    LogoMotionShape(
      id: 'circle',
      isBody: true,
      fillPath: Path()
        ..moveTo(512, 32)
        ..arcToPoint(
          const Offset(512, 992),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..arcToPoint(
          const Offset(512, 32),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..close(),
      fillLight: const Color(0xFFB1161A),
      fillDark: const Color(0xFFB1161A),
      fillStart: 0.45,
      fillEnd: 0.68,
      strokePath: Path()
        ..moveTo(512, 32)
        ..arcToPoint(
          const Offset(512, 992),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..arcToPoint(
          const Offset(512, 32),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..close(),
      strokeStart: 0.0,
      strokeEnd: 0.45,
    ),
    LogoMotionShape(
      id: 'letter_i',
      fillPath: Path()
        ..moveTo(214, 274)
        ..lineTo(356, 274)
        ..lineTo(356, 750)
        ..lineTo(214, 750)
        ..close(),
      fillLight: const Color(0xFFFFFFFF),
      fillDark: const Color(0xFFFFFFFF),
      fillStart: 0.54,
      fillEnd: 0.76,
      strokePath: Path()
        ..moveTo(214, 274)
        ..lineTo(356, 274)
        ..lineTo(356, 750)
        ..lineTo(214, 750)
        ..close(),
      strokeStart: 0.2,
      strokeEnd: 0.44,
    ),
    LogoMotionShape(
      id: 'letter_f',
      fillPath: Path()
        ..moveTo(455, 274)
        ..lineTo(800, 274)
        ..lineTo(800, 377)
        ..lineTo(597, 377)
        ..lineTo(597, 431)
        ..lineTo(769, 431)
        ..lineTo(769, 532)
        ..lineTo(597, 532)
        ..lineTo(597, 750)
        ..lineTo(455, 750)
        ..close(),
      fillLight: const Color(0xFFFFFFFF),
      fillDark: const Color(0xFFFFFFFF),
      fillStart: 0.58,
      fillEnd: 0.8,
      strokePath: Path()
        ..moveTo(455, 274)
        ..lineTo(800, 274)
        ..lineTo(800, 377)
        ..lineTo(597, 377)
        ..lineTo(597, 431)
        ..lineTo(769, 431)
        ..lineTo(769, 532)
        ..lineTo(597, 532)
        ..lineTo(597, 750)
        ..lineTo(455, 750)
        ..close(),
      strokeStart: 0.28,
      strokeEnd: 0.56,
    ),
    LogoMotionShape(
      id: 'dot',
      fillPath: Path()
        ..moveTo(750, 635)
        ..lineTo(800, 664)
        ..lineTo(800, 722)
        ..lineTo(750, 751)
        ..lineTo(700, 722)
        ..lineTo(700, 664)
        ..close(),
      fillLight: const Color(0xFFFFFFFF),
      fillDark: const Color(0xFFFFFFFF),
      fillStart: 0.66,
      fillEnd: 0.86,
      strokePath: Path()
        ..moveTo(750, 635)
        ..lineTo(800, 664)
        ..lineTo(800, 722)
        ..lineTo(750, 751)
        ..lineTo(700, 722)
        ..lineTo(700, 664)
        ..close(),
      strokeStart: 0.42,
      strokeEnd: 0.68,
    ),
  ],
);

final LogoMotionSpec modernLogoMotion = LogoMotionSpec(
  viewBox: const Rect.fromLTWH(0, 0, 1024, 1024),
  bodyCenter: const Offset(512, 512),
  bodyRadius: 480.0,
  shapes: [
    LogoMotionShape(
      id: 'circle',
      isBody: true,
      fillPath: Path()
        ..moveTo(512, 32)
        ..arcToPoint(
          const Offset(512, 992),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..arcToPoint(
          const Offset(512, 32),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..close(),
      fillLight: const Color(0xFFB1161A),
      fillDark: const Color(0xFFB1161A),
      fillStart: 0.45,
      fillEnd: 0.68,
      strokePath: Path()
        ..moveTo(512, 32)
        ..arcToPoint(
          const Offset(512, 992),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..arcToPoint(
          const Offset(512, 32),
          radius: const Radius.circular(480),
          largeArc: true,
          clockwise: true,
        )
        ..close(),
      strokeStart: 0.0,
      strokeEnd: 0.45,
    ),
    LogoMotionShape(
      id: 'letter_i',
      fillPath: Path()
        ..moveTo(214, 274)
        ..lineTo(356, 274)
        ..lineTo(356, 750)
        ..lineTo(214, 750)
        ..close(),
      fillLight: const Color(0xFFFFFFFF),
      fillDark: const Color(0xFFFFFFFF),
      fillStart: 0.54,
      fillEnd: 0.76,
      strokePath: Path()
        ..moveTo(214, 274)
        ..lineTo(356, 274)
        ..lineTo(356, 750)
        ..lineTo(214, 750)
        ..close(),
      strokeStart: 0.2,
      strokeEnd: 0.44,
    ),
    LogoMotionShape(
      id: 'letter_f',
      fillPath: Path()
        ..moveTo(455, 274)
        ..lineTo(800, 274)
        ..lineTo(800, 377)
        ..lineTo(597, 377)
        ..lineTo(597, 431)
        ..lineTo(769, 431)
        ..lineTo(769, 532)
        ..lineTo(597, 532)
        ..lineTo(597, 750)
        ..lineTo(455, 750)
        ..close(),
      fillLight: const Color(0xFFFFFFFF),
      fillDark: const Color(0xFFFFFFFF),
      fillStart: 0.58,
      fillEnd: 0.8,
      strokePath: Path()
        ..moveTo(455, 274)
        ..lineTo(800, 274)
        ..lineTo(800, 377)
        ..lineTo(597, 377)
        ..lineTo(597, 431)
        ..lineTo(769, 431)
        ..lineTo(769, 532)
        ..lineTo(597, 532)
        ..lineTo(597, 750)
        ..lineTo(455, 750)
        ..close(),
      strokeStart: 0.28,
      strokeEnd: 0.56,
    ),
    LogoMotionShape(
      id: 'dot',
      fillPath: Path()
        ..moveTo(750, 635)
        ..lineTo(800, 664)
        ..lineTo(800, 722)
        ..lineTo(750, 751)
        ..lineTo(700, 722)
        ..lineTo(700, 664)
        ..close(),
      fillLight: const Color(0xFFFFFFFF),
      fillDark: const Color(0xFFFFFFFF),
      fillStart: 0.66,
      fillEnd: 0.86,
      strokePath: Path()
        ..moveTo(750, 635)
        ..lineTo(800, 664)
        ..lineTo(800, 722)
        ..lineTo(750, 751)
        ..lineTo(700, 722)
        ..lineTo(700, 664)
        ..close(),
      strokeStart: 0.42,
      strokeEnd: 0.68,
    ),
  ],
);
