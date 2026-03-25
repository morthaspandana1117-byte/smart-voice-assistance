import 'package:flutter/material.dart';
import '../services/maps_service.dart';

class MapsScreen extends StatefulWidget {
  final String? initialLocation;

  const MapsScreen({Key? key, this.initialLocation}) : super(key: key);

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {

  late TextEditingController _locationController;

  @override
  void initState() {
    super.initState();
    _locationController = TextEditingController(
      text: widget.initialLocation ?? "",
    );
  }

  void _openMaps() {
    MapsService.openLocation(_locationController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Smart Maps")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: "Enter or speak location",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _openMaps,
              child: const Text("Go to Maps"),
            ),
          ],
        ),
      ),
    );
  }
}
