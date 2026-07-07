import 'package:flutter/material.dart';

class SosService {
  // Activate SOS
  Future<void> activateSOS(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("🚨 SOS Activated"),
        backgroundColor: Colors.red,
      ),
    );
  }

  // Emergency Call
  Future<void> callEmergency(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("📞 Calling Emergency Services..."),
      ),
    );
  }

  // Share Current Location
  Future<void> shareLocation(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("📍 Sharing Current Location..."),
      ),
    );
  }

  // Flashlight SOS
  Future<void> flashlightSOS(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("🔦 Flashlight SOS Activated"),
      ),
    );
  }

  // Play Emergency Alarm
  Future<void> playAlarm(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("🔊 Emergency Alarm Started"),
      ),
    );
  }

  // Stop Alarm
  Future<void> stopAlarm(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("🔇 Alarm Stopped"),
      ),
    );
  }
}