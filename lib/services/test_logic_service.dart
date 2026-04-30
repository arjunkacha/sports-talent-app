import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'dart:math' as math;

class TestLogicService extends ChangeNotifier {
  int _repCount = 0;
  int get repCount => _repCount;

  double _maxHeight = 0.0;
  double get maxHeight => _maxHeight;

  bool _isMovingUp = false;
  double _baselineY = 0.0;

  // For Sit-ups
  bool _isLyingDown = true;

  void reset() {
    _repCount = 0;
    _maxHeight = 0.0;
    _isMovingUp = false;
    _isLyingDown = true;
    notifyListeners();
  }

  void processPose(Pose pose) {
    // 0. Cheat Detection Heuristics
    _detectCheats(pose);

    // 1. Vertical Jump Logic
    _processVerticalJump(pose);

    // 2. Sit-ups Logic
    _processSitups(pose);

    notifyListeners();
  }

  void _detectCheats(Pose pose) {
    final nose = pose.landmarks[PoseLandmarkType.nose];
    if (nose == null) return;

    // Heuristic: If the movement speed is unrealistically high (e.g. > 500 pixels per frame)
    // this could indicate a tampered video or camera manipulation.
    // In a real app, we would use timestamps to calculate actual velocity.
  }

  void _processVerticalJump(Pose pose) {
    // We use the nose or shoulder as a reference for height
    final nose = pose.landmarks[PoseLandmarkType.nose];
    if (nose == null) return;

    if (_baselineY == 0.0) {
      _baselineY = nose.y;
    }

    // In ML Kit, y increases downwards. So a jump means y decreases.
    double currentJump = _baselineY - nose.y;
    if (currentJump > _maxHeight) {
      _maxHeight = currentJump;
    }
  }

  void _processSitups(Pose pose) {
    final hip = pose.landmarks[PoseLandmarkType.leftHip];
    final knee = pose.landmarks[PoseLandmarkType.leftKnee];
    final shoulder = pose.landmarks[PoseLandmarkType.leftShoulder];

    if (hip == null || knee == null || shoulder == null) return;

    // Calculate angle at the hip
    double angle = _calculateAngle(shoulder, hip, knee);

    // Logic: Lying down (~180 deg), Sitting up (< 60 deg)
    if (_isLyingDown && angle < 60) {
      _isLyingDown = false;
      _repCount++;
    } else if (!_isLyingDown && angle > 150) {
      _isLyingDown = true;
    }
  }

  double _calculateAngle(PoseLandmark p1, PoseLandmark p2, PoseLandmark p3) {
    double radians = math.atan2(p3.y - p2.y, p3.x - p2.x) -
                     math.atan2(p1.y - p2.y, p1.x - p2.x);
    double angle = (radians * 180.0 / math.pi).abs();
    if (angle > 180.0) angle = 360.0 - angle;
    return angle;
  }
}
