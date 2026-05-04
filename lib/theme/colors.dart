import 'package:flutter/material.dart';

// ── Day theme (โทนฟ้าสด จากภาพ) ──────────────────────
class DayColors {
  static const primary        = Color(0xFF1CA8F6); // ฟ้าหลัก จากภาพ
  static const primaryDark    = Color(0xFF0A7AC4); // ฟ้าเข้ม (accent / pressed)
  static const background     = Color(0xFFFFFFFF); // ขาวบริสุทธิ์
  static const scaffold       = Color(0xFFF5F5F5); // พื้นหลังหน้าจอ
  static const surface        = Color(0xFFE8F7FE); // card / input bg
  static const onPrimary      = Color(0xFFFFFFFF); // text บน primary
  static const onBackground   = Color(0xFF1A1A2E); // text หลัก
  static const onSurface      = Color(0xFF3A3A50); // text รอง
  static const hint           = Color(0xFF9EAAB5); // placeholder
  static const divider        = Color(0xFFDDE9F0); // เส้นแบ่ง
  static const error          = Color(0xFFE53935); // error
}

// ── Night theme (dark navy + cyan accent) ────────────
class NightColors {
  static const primary        = Color(0xFF29B6F6); // ฟ้าสว่างบนพื้นมืด
  static const primaryDark    = Color(0xFF00E5FF); // cyan accent / glow
  static const background     = Color(0xFF0D1117); // navy ดำ GitHub-style
  static const scaffold       = Color(0xFF1C2128); // พื้นหลังหน้าจอ
  static const surface        = Color(0xFF161B22); // card / input bg
  static const onPrimary      = Color(0xFF0D1117); // text บน primary
  static const onBackground   = Color(0xFFE6EDF3); // text หลัก (ขาวอมฟ้า)
  static const onSurface      = Color(0xFF8B949E); // text รอง
  static const hint           = Color(0xFF484F58); // placeholder
  static const divider        = Color(0xFF21262D); // เส้นแบ่ง
  static const error          = Color(0xFFFF5555); // error
}
