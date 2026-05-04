import 'dart:async';
import 'package:flutter/foundation.dart';

class SessionManager {
  static Timer? _morningTimer;
  static Timer? _eveningTimer;
  static VoidCallback? _onSessionExpired;

  static void startSession(VoidCallback onSessionExpired) {
    _onSessionExpired = onSessionExpired;
    _scheduleLogouts();
  }

  static void stopSession() {
    _morningTimer?.cancel();
    _eveningTimer?.cancel();
    _morningTimer = null;
    _eveningTimer = null;
  }

  static void _scheduleLogouts() {
    _morningTimer?.cancel();
    _eveningTimer?.cancel();

    final now = _thaiNow();

    _morningTimer = _timerFor(now, hour: 7,  minute: 59, second: 59);
    _eveningTimer = _timerFor(now, hour: 20, minute: 59, second: 59);
  }

  static Timer _timerFor(DateTime now, {required int hour, required int minute, required int second}) {
  var target = DateTime(now.year, now.month, now.day, hour, minute, second);

  if (!now.isBefore(target)) {
    target = target.add(const Duration(days: 1));
  }

  final delay = target.difference(now);

  debugPrint('🔒 Logout scheduled at: ${target.year}-${target.month.toString().padLeft(2,'0')}-${target.day.toString().padLeft(2,'0')} '
      '${target.hour.toString().padLeft(2,'0')}:${target.minute.toString().padLeft(2,'0')}:${target.second.toString().padLeft(2,'0')} (Thai time)');
  debugPrint('⏱  Time until logout: ${delay.inHours}h ${delay.inMinutes % 60}m ${delay.inSeconds % 60}s');

  return Timer(delay, () {
    debugPrint('🔒 Session expired at ${hour.toString().padLeft(2,'0')}:${minute.toString().padLeft(2,'0')}:${second.toString().padLeft(2,'0')} Thai time');
    _onSessionExpired?.call();
  });
}

  /// คืน DateTime ปัจจุบันในเวลาไทย (UTC+7)
  /// ถ้า device ตั้ง timezone ไทยอยู่แล้ว → ใช้ DateTime.now() ตรงๆ ได้เลย
  static DateTime _thaiNow() {
    return DateTime.now().toUtc().add(const Duration(hours: 7));
  }
}