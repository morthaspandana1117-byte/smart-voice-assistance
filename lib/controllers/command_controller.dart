import 'package:flutter/material.dart';
import '../modules/maps_screen.dart';
import '../modules/notes_screen.dart';
import '../modules/search_screen.dart';
import '../services/call_service.dart';

class CommandController {

  static void processCommand(BuildContext context, String command) {

    command = command.toLowerCase();

    // MAPS
    if (command.contains("map") || command.contains("location")) {

      String location = command
          .replaceAll("open maps", "")
          .replaceAll("show map", "")
          .trim();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MapsScreen(initialLocation: location),
        ),
      );
    }

    // GOOGLE SEARCH
    else if (command.contains("search")) {

      String query = command.replaceAll("search", "").trim();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SearchScreen(initialQuery: query),
        ),
      );
    }

    // NOTES
    else if (command.contains("note")) {

      String note = command.replaceAll("note", "").trim();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => NotesScreen(initialNote: note),
        ),
      );
    }

    // CALL
    else if (command.contains("call")) {

      String name = command.replaceAll("call", "").trim();

      CallService.callContact(name);
    }

  }
}