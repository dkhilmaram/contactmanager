// lib/add_contact_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contact-provider.dart';
import 'contact.dart';

class AddContactPage extends StatefulWidget {
  final Contact? contact;
  final int? index;

  const AddContactPage({super.key, this.contact, this.index});

  @override
  _AddContactPageState createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {
  final _formKey = GlobalKey<FormState>();
  late String name;
  late String phone;
  late String email;

  @override
  void initState() {
    super.initState();
    name = widget.contact?.name ?? '';
    phone = widget.contact?.phone ?? '';
    email = widget.contact?.email ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final contactProvider = Provider.of<ContactProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text(widget.contact == null ? 'Add Contact' : 'Edit Contact')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: name,
                decoration: InputDecoration(labelText: 'Name'),
                onSaved: (val) => name = val!,
                validator: (val) => val!.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                initialValue: phone,
                decoration: InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
                onSaved: (val) => phone = val!,
                validator: (val) => val!.isEmpty ? 'Enter phone' : null,
              ),
              TextFormField(
                initialValue: email,
                decoration: InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                onSaved: (val) => email = val!,
                validator: (val) => val!.isEmpty ? 'Enter email' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text(widget.contact == null ? 'Add' : 'Update'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    if (widget.contact == null) {
                      contactProvider.addContact(Contact(name: name, phone: phone, email: email));
                    } else {
                      contactProvider.editContact(widget.index!, Contact(name: name, phone: phone, email: email));
                    }
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
