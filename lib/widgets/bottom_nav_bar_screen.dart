import 'package:flutter/material.dart';
import '../model/contact.dart';

class BottomNavBarScreen extends StatefulWidget {
  final Function(Contact) onAdd;
  const BottomNavBarScreen({super.key, required this.onAdd});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final keyboardPadding = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      padding: EdgeInsets.only(left: 16, right: 16, top: 20, bottom: keyboardPadding + 20),
      decoration: const BoxDecoration(color: Color(0xFF29384D), borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/route.png', height: 30),
            const SizedBox(height: 20),
            _buildPreview(),
            const SizedBox(height: 20),
            _buildField(nameController, "Enter User Name"),
            const SizedBox(height: 12),
            _buildField(emailController, "Enter User Email"),
            const SizedBox(height: 12),
            _buildField(phoneController, "Enter User Phone"),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFF1D4), minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  widget.onAdd(Contact(name: nameController.text, email: emailController.text, phone: phoneController.text, image: 'assets/images/user_placeholder.jpg'));
                  Navigator.pop(context);
                }
              },
              child: const Text("Enter user", style: TextStyle(color: Color(0xFF29384D), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreview() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: const Color(0xFFFFF1D4)), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.asset(nameController.text.isEmpty ? 'assets/images/add_image_icon..png' : 'assets/images/user_placeholder.jpg', width: 70, height: 70, fit: BoxFit.cover)),
          const SizedBox(width: 15),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(nameController.text.isEmpty ? "User Name" : nameController.text, style: const TextStyle(color: Color(0xFFFFF1D4), fontWeight: FontWeight.bold)),
            Text(emailController.text.isEmpty ? "example@email.com" : emailController.text, style: const TextStyle(color: Color(0xFFFFF1D4), fontSize: 12)),
            Text(phoneController.text.isEmpty ? "+200000000000" : phoneController.text, style: const TextStyle(color: Color(0xFFFFF1D4), fontSize: 12)),
          ]),
        ],
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      onChanged: (v) => setState(() {}),
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Colors.grey), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFFFF1D4))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFFFF1D4)))),
    );
  }
}