import 'package:flutter/material.dart';
import '../services/voice_service.dart';
import '../controllers/command_controller.dart';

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

  void _listen() async {
    if (!_isListening) {
      bool available = await _voiceService.initialize();

      if (available) {
        setState(() => _isListening = true);

        _voiceService.startListening((recognizedText) {
          setState(() {
            _text = recognizedText;
          });

          CommandController.processCommand(context, recognizedText);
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
