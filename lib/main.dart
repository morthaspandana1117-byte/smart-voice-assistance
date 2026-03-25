import 'package:flutter/material.dart';
import 'package:smart_voice_assistance/services/alarm_service.dart';
import 'modules/voice_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize alarm notifications
  await AlarmService.init();

  runApp(const SmartAssistantApp());
}

class SmartAssistantApp extends StatelessWidget {
  const SmartAssistantApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VoiceScreen(),
    );
  }
}
