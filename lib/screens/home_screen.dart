import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/bottom_nav_bar_screen.dart';
import '../widgets/contact_card.dart';
import '../model/contact.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contact> contacts = [
    Contact(name: "Leo Messi", email: "messi@route.com", phone: "+2011111111", image: "assets/images/user_placeholder.jpg"),
    Contact(name: "El-balf", email: "elbalf@route.com", phone: "+2016666666", image: "assets/images/EL-balf.png"),
    Contact(name: "GOAT", email: "goat@route.com", phone: "+2010000000", image: "assets/images/goat.png"),
    Contact(name: "Leo Messi 2", email: "messi2@route.com", phone: "+2012222222", image: "assets/images/leo_messi_2.png"),
  ];

  void deleteContact(int index) {
    setState(() {
      contacts.removeAt(index);
    });
  }

  void addContact(Contact contact) {
    setState(() {
      contacts.add(contact);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF29384D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Image.asset('assets/images/route.png', height: 35),
      ),
      body: contacts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/list-purple-Xetxuqguwn.png', width: 250),
            const SizedBox(height: 20),
            const Text("There is No Contacts Added Here",
                style: TextStyle(color: Color(0xFFFFF1D4), fontSize: 18)),
          ],
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            return ContactCard(
              contact: contacts[index],
              onDelete: () => deleteContact(index),
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (contacts.isNotEmpty)
            FloatingActionButton(
              heroTag: "del",
              backgroundColor: const Color(0xFFF93E3E),
              onPressed: () => setState(() => contacts.clear()),
              child: SvgPicture.asset(
                'assets/icons/delete_2.svg',
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: "add",
            backgroundColor: const Color(0xFFFFF1D4),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => BottomNavBarScreen(onAdd: addContact),
              );
            },
            child: SvgPicture.asset('assets/icons/Icon_+.svg'),
          ),
        ],
      ),
    );
  }
}