import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

class CallService {

  // 📞 Call Using Phone Number
  static Future<void> callNumber(String number) async {
    if (number.isEmpty) return;

    var permission = await Permission.phone.request();
    if (!permission.isGranted) {
      print("Phone permission denied");
      return;
    }

    final Uri callUri = Uri(scheme: 'tel', path: number);

    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      print("Could not open dialer");
    }
  }

  // 📞 Call Using Contact Name
  static Future<void> callContact(String name) async {
    if (name.isEmpty) return;

    var permission = await Permission.contacts.request();
    if (!permission.isGranted) {
      print("Contacts permission denied");
      return;
    }

    List<Contact> contacts = await FlutterContacts.getContacts(
      withProperties: true,
      withPhoto: false,
    );

    for (var contact in contacts) {
      if (contact.displayName != null &&
          contact.displayName!
              .toLowerCase()
              .contains(name.toLowerCase())) {

        if (contact.phones.isNotEmpty) {
          String number = contact.phones.first.number;
          await callNumber(number);
          return;
        }
      }
    }

    print("Contact not found");
  }
}
