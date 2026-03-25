import 'package:flutter/material.dart';
import '../services/search_service.dart';

class SearchScreen extends StatefulWidget {
  final String? initialQuery;

  const SearchScreen({Key? key, this.initialQuery}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.initialQuery ?? "",
    );
  }

  void _googleSearch() {
    SearchService.searchGoogle(_controller.text);
  }

  void _youtubeSearch() {
    SearchService.searchYoutube(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Smart Search")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter search text",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _googleSearch,
                  child: const Text("Google"),
                ),
                ElevatedButton(
                  onPressed: _youtubeSearch,
                  child: const Text("YouTube"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
