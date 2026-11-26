import 'package:flutter/material.dart';

class Contact {
  String name;
  String number;

  Contact({
    required this.name,
    required this.number,
  });
}

List<Contact> contacts = [
  Contact(name: "Ahmed Ali", number: "0123456789"),
  Contact(name: "Ali Mohamed", number: "0194739893"),
  Contact(name: "Mohamed Ali", number: "0123456789"),
  Contact(name: "Hussein Ali", number: "09288488993"),
  Contact(name: "Usama Mohamed", number: "44556556"),
  Contact(name: "Med Usama", number: "6555626"),
  Contact(name: "Ali Usama", number: "45526556"),
  Contact(name: "Hussein", number: "0956288993"),
  Contact(name: "Mohamed Fahmy", number: "15288488993"),
  Contact(name: "Yousef Mostafa", number: "100288488993"),
  Contact(name: "Awd Reda", number: "55188993"),
  Contact(name: "Ahmed Ali", number: "0123456789"),
  Contact(name: "Ali Mohamed", number: "0194739893"),
  Contact(name: "Mohamed Ali", number: "0123456789"),
  Contact(name: "Hussein Ali", number: "09288488993"),
  Contact(name: "Usama Mohamed", number: "44556556"),
  Contact(name: "Med Usama", number: "6555626"),
  Contact(name: "Ali Usama", number: "45526556"),
  Contact(name: "Hussein", number: "0956288993"),
  Contact(name: "Mohamed Fahmy", number: "15288488993"),
  Contact(name: "Yousef Mostafa", number: "100288488993"),
  Contact(name: "Awd Reda", number: "55188993"),
];

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFADD7AA),

      appBar: AppBar(
        title: const Text(
          "Contacts Screen",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4436FF),
        elevation: 0,
      ),

      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          Contact contact = contacts[index];

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 5,
            ),

            leading: CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF009688),
              child: Text(
                contact.name[0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),

            title: Text(
              contact.name,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF3F3A40),
                fontWeight: FontWeight.w400,
              ),
            ),

            subtitle: Text(
              contact.number,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF777277),
              ),
            ),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    print("Message ${contact.name}");
                  },
                  icon: const Icon(
                    Icons.message,
                    color: Color(0xFF40DF42),
                    size: 22,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    print("Call ${contact.name}");
                  },
                  icon: const Icon(
                    Icons.phone,
                    color: Color(0xFFF03AA2),
                    size: 22,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}