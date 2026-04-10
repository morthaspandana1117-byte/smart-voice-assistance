import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../services/voice_service.dart';
import '../controllers/command_controller.dart';
import '../services/alarm_service.dart'; // ✅ ADD THIS

class VoiceScreen extends StatefulWidget {
  final Function(String)? onCommand;

  const VoiceScreen({Key? key, this.onCommand}) : super(key: key);

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends State<VoiceScreen> {
  final VoiceService _voiceService = VoiceService();

  bool _isListening = false;
  String _text = "Press mic and speak";

  @override
  void initState() {
    super.initState();
    requestPermissions();
  }

  // ✅ Request notification permission
  Future<void> requestPermissions() async {
    await Permission.microphone.request();
    await Permission.notification.request();
  }

  // 🎤 Listen function
  void _listen() async {

    if (!_isListening) {
      bool available = await _voiceService.initialize();

      if (available) {
        setState(() => _isListening = true);

        _voiceService.startListening((recognizedText) async {
          print("Recognized: $recognizedText");

          setState(() {
            _text = recognizedText;
          });

          String command = recognizedText.toLowerCase();

          // 🔥 ALARM COMMAND
          if (command.contains("alarm")) {

            int? hour;
            int? minute;

            bool isPM = command.contains("pm");
            bool isAM = command.contains("am");

            // ✅ Case 1: Format like "11:35"
            if (command.contains(":")) {
              List<String> parts = command.split(":");

              if (parts.length >= 2) {
                hour = int.tryParse(parts[0].replaceAll(RegExp(r'[^0-9]'), ''));
                minute = int.tryParse(parts[1].replaceAll(RegExp(r'[^0-9]'), ''));
              }
            }

            // ✅ Case 2: Format like "11 35"
            else {
              List<String> words = command.split(" ");

              for (int i = 0; i < words.length; i++) {
                if (int.tryParse(words[i]) != null) {
                  hour = int.parse(words[i]);

                  if (i + 1 < words.length &&
                      int.tryParse(words[i + 1]) != null) {
                    minute = int.parse(words[i + 1]);
                  }
                  break;
                }
              }
            }

            // ❗ Validation
            if (hour == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Say time like 6 am or 11:35 pm")),
              );
              return;
            }

            minute ??= 0;

            // ✅ AM/PM Conversion
            if (isPM && hour < 12) {
              hour += 12;
            }

            if (isAM && hour == 12) {
              hour = 0;
            }

            await AlarmService.scheduleAlarm(hour, minute);

            // ✅ Display user-friendly format
            String displayHour = (hour % 12 == 0 ? 12 : hour % 12).toString();
            String period = hour >= 12 ? "PM" : "AM";

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Alarm set for $displayHour:${minute.toString().padLeft(2, '0')} $period",
                ),
              ),
            );
          } 
          // 🔥 OTHER COMMANDS
          else {
            CommandController.processCommand(context, recognizedText);
          }
        });
      }
    } else {
      _voiceService.stopListening();
      setState(() => _isListening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Smart Voice Assistant")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _text,
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              FloatingActionButton(
                onPressed: _listen,
                child: Icon(_isListening ? Icons.stop : Icons.mic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}