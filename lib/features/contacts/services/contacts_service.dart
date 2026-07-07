import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class ContactsService {
  // Temporary contact list (Phase 2.1)
  final List<ContactModel> _contacts = [
    const ContactModel(
      id: "1",
      name: "Police",
      phoneNumber: "100",
      icon: Icons.local_police,
      color: Colors.blue,
    ),
    const ContactModel(
      id: "2",
      name: "Ambulance",
      phoneNumber: "108",
      icon: Icons.medical_services,
      color: Colors.red,
    ),
    const ContactModel(
      id: "3",
      name: "Fire Station",
      phoneNumber: "101",
      icon: Icons.local_fire_department,
      color: Colors.orange,
    ),
    const ContactModel(
      id: "4",
      name: "Disaster Helpline",
      phoneNumber: "1070",
      icon: Icons.support_agent,
      color: Colors.green,
    ),
  ];

  List<ContactModel> getContacts() {
    return _contacts;
  }

  void addContact(ContactModel contact) {
    _contacts.add(contact);
  }

  void removeContact(String id) {
    _contacts.removeWhere((contact) => contact.id == id);
  }

  void toggleFavorite(String id) {
    final index = _contacts.indexWhere((contact) => contact.id == id);

    if (index != -1) {
      final contact = _contacts[index];

      _contacts[index] = contact.copyWith(
        isFavorite: !contact.isFavorite,
      );
    }
  }
}