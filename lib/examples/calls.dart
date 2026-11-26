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


class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {


  String getInitials(String name) {
    List<String> words = name.trim().split(" ");

    if (words.length >= 2) {
      return "${words[0][0]}${words[1][0]}".toUpperCase();
    }

    return name.substring(0, 1).toUpperCase();
  }


  void deleteContact(int index) {
    Contact deletedContact = contacts[index];

    setState(() {
      contacts.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "${deletedContact.name} deleted",
        ),

        action: SnackBarAction(
          label: "UNDO",

          onPressed: () {
            setState(() {
              contacts.insert(index, deletedContact);
            });
          },
        ),
      ),
    );
  }


  void openContact(Contact contact) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ContactDetailsScreen(
            contact: contact,
          );
        },
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),


      appBar: AppBar(
        backgroundColor: const Color(0xFF0A9992),
        elevation: 0,

        title: const Text(
          "Contacts Screen",

          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w400,
          ),
        ),

        centerTitle: false,
      ),


      body: ListView.builder(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.only(
          top: 8,
          bottom: 10,
        ),

        itemCount: contacts.length,

        itemBuilder: (context, index) {

          Contact contact = contacts[index];


          return Dismissible(
            key: ValueKey(
              "${contact.name}_${contact.number}_$index",
            ),

            direction: DismissDirection.horizontal,


            background: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),

              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),

              alignment: Alignment.centerLeft,

              padding: const EdgeInsets.only(
                left: 25,
              ),

              child: const Icon(
                Icons.delete,
                color: Colors.white,
                size: 30,
              ),
            ),



            secondaryBackground: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),

              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),

              alignment: Alignment.centerRight,

              padding: const EdgeInsets.only(
                right: 25,
              ),

              child: const Icon(
                Icons.delete,
                color: Colors.white,
                size: 30,
              ),
            ),


            confirmDismiss: (direction) async {

              return await showDialog<bool>(
                context: context,

                builder: (context) {
                  return AlertDialog(
                    title: const Text(
                      "Delete Contact",
                    ),

                    content: Text(
                      "Are you sure you want to delete ${contact.name}?",
                    ),

                    actions: [

                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            false,
                          );
                        },

                        child: const Text(
                          "CANCEL",
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            true,
                          );
                        },

                        child: const Text(
                          "DELETE",

                          style: TextStyle(
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },


            onDismissed: (direction) {
              deleteContact(index);
            },


            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 5,
              ),


              onTap: () {
                openContact(contact);
              },


              leading: CircleAvatar(
                radius: 20,

                backgroundColor: const Color(0xFF0A9992),

                child: Text(
                  getInitials(contact.name),

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),


              title: Text(
                contact.name,

                maxLines: 1,
                overflow: TextOverflow.ellipsis,

                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF454045),
                  fontWeight: FontWeight.w400,
                ),
              ),


              subtitle: Text(
                contact.number,

                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF817B81),
                ),
              ),


              trailing: Row(
                mainAxisSize: MainAxisSize.min,

                children: [


                  IconButton(
                    padding: EdgeInsets.zero,

                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),

                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Message ${contact.name}",
                          ),
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.message,
                      size: 22,
                      color: Color(0xFFFF9977),
                    ),
                  ),


                  IconButton(
                    padding: EdgeInsets.zero,

                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),

                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Call ${contact.name}",
                          ),
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.phone,
                      size: 22,
                      color: Color(0xFF55ff55),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


class ContactDetailsScreen extends StatelessWidget {

  final Contact contact;

  const ContactDetailsScreen({
    super.key,
    required this.contact,
  });


  String getInitials(String name) {
    List<String> words = name.trim().split(" ");

    if (words.length >= 2) {
      return "${words[0][0]}${words[1][0]}".toUpperCase();
    }

    return name.substring(0, 1).toUpperCase();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),


      appBar: AppBar(
        backgroundColor: const Color(0xFF4407ff),
        elevation: 0,

        title: const Text(
          "Contact Details",

          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
          ),
        ),
      ),


      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [


            CircleAvatar(
              radius: 65,

              backgroundColor: const Color(0xFF4407ff),

              child: Text(
                getInitials(contact.name),

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 25),


            Text(
              contact.name,

              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF454045),
              ),
            ),

            const SizedBox(height: 10),


            Text(
              contact.number,

              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF817B81),
              ),
            ),

            const SizedBox(height: 35),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [


                ElevatedButton.icon(
                  onPressed: () {

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Message ${contact.name}",
                        ),
                      ),
                    );
                  },

                  icon: const Icon(
                    Icons.message,
                  ),

                  label: const Text(
                    "Message",
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4407ff),
                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                ),

                const SizedBox(width: 15),


                ElevatedButton.icon(
                  onPressed: () {

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Call ${contact.name}",
                        ),
                      ),
                    );
                  },

                  icon: const Icon(
                    Icons.phone,
                  ),

                  label: const Text(
                    "Call",
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4407ff),
                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}