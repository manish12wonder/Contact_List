import 'package:flutter/material.dart';
import 'contact_model.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatefulWidget {
  const ContactApp({super.key});

  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     title: 'Contact App',
  //     debugShowCheckedModeBanner: false,
  //     theme: ThemeData(primarySwatch: Colors.teal),
  //     home: ContactListScreen(onToggleTheme: () {  }, isDarkMode: null,),
  //   );
  // }

  @override
  State<ContactApp> createState() => _MyAppState();
}

class _MyAppState extends State<ContactApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dynamic Theme Switcher',
      debugShowCheckedModeBanner: false,
      // Apply current theme mode
      themeMode: _themeMode,

      // Light Theme
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.deepPurple,
        useMaterial3: true,
      ),

      // Dark Theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurple,
        useMaterial3: true,
      ),

      home: ContactListScreen(onToggleTheme: _toggleTheme, isDarkMode: _themeMode == ThemeMode.dark ,),
    );
  }
}

class ContactListScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  ContactListScreen({super.key, required this.onToggleTheme, required this.isDarkMode});
  //ContactListScreen({super.key});

  final List<Contact> contacts = [
    Contact(name: 'Manish', phoneNumber: '99999 11111'),
    Contact(name: 'Ravi', phoneNumber: '88888 22222'),
    Contact(name: 'Sneha', phoneNumber: '77777 33333'),
    Contact(name: 'Ish', phoneNumber: '99999 11111'),
    Contact(name: 'Ravi', phoneNumber: '88888 22222'),
    Contact(name: 'Sneha', phoneNumber: '77777 33333'),
    Contact(name: 'Amit', phoneNumber: '66666 44444'),
    Contact(name: 'Ravi', phoneNumber: '88888 22222'),
    Contact(name: 'Sneha', phoneNumber: '77777 33333'),
    Contact(name: 'Amit', phoneNumber: '66666 44444'),
    Contact(name: 'Ravi', phoneNumber: '88888 22222'),
    Contact(name: 'Sneha', phoneNumber: '77777 33333'),
    Contact(name: 'Amit', phoneNumber: '66666 44444'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact List"),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: Text(
              isDarkMode ? '☀️' : '🌙',
              style: const TextStyle(fontSize: 20),
            ),
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(contact.name),
            subtitle: Text(contact.phoneNumber),
            trailing: const Icon(Icons.phone, color: Colors.green),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Feature coming soon!'))
        );
      },
        child: const Icon(Icons.add),
      ),
    );
  }
}


