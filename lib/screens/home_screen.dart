import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/reminder.dart'; // Import your Reminder model

// Dummy data for testing (remove later when using Hive)
final List<Reminder> dummyReminders = [
  Reminder(title: 'Buy milk', locationName: 'Grocery Store', time: DateTime.now().add(Duration(hours: 2))),
  Reminder(title: 'Call mom', time: DateTime.now().add(Duration(days: 1))),
  Reminder(title: 'Gym session', locationName: 'Gym', isDone: true),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Reminder> reminders = dummyReminders; // Will load from Hive later
  List<Reminder> filteredReminders = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredReminders = reminders;
    _searchController.addListener(_filterReminders);
  }

  void _filterReminders() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredReminders = reminders.where((reminder) {
        return reminder.title.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reminders', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {}, // Search is in the body, but you can add more here if needed
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary],
                ),
              ),
              child: Text(
                'Reminder App',
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Locations'),
              onTap: () {
                // Navigate to LocationsScreen (build later)
                Navigator.pop(context);
                // Navigator.push(context, MaterialPageRoute(builder: (_) => LocationsScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('User Context'),
              onTap: () {
                // Navigate to UserContextScreen
                Navigator.pop(context);
                // Navigator.push(context, MaterialPageRoute(builder: (_) => UserContextScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.storage),
              title: const Text('Local Database'),
              onTap: () {
                // Navigate to LocalDatabaseScreen
                Navigator.pop(context);
                // Navigator.push(context, MaterialPageRoute(builder: (_) => LocalDatabaseScreen()));
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search reminders...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredReminders.length,
              itemBuilder: (context, index) {
                final reminder = filteredReminders[index];
                return Dismissible(
                  key: Key(reminder.title),
                  background: Container(color: Colors.red),
                  onDismissed: (direction) {
                    setState(() {
                      reminders.remove(reminder);
                      filteredReminders.remove(reminder);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${reminder.title} deleted')),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                    child: ListTile(
                      title: Text(
                        reminder.title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          decoration: reminder.isDone ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Text(
                        reminder.locationName != null
                            ? 'At ${reminder.locationName} ${reminder.time?.toString() ?? ''}'
                            : reminder.time?.toString() ?? '',
                      ),
                      trailing: Checkbox(
                        value: reminder.isDone,
                        onChanged: (bool? value) {
                          setState(() {
                            reminder.isDone = value ?? false;
                          });
                        },
                      ),
                      onTap: () {
                        // Edit reminder (navigate to CreateReminderScreen with data)
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to CreateReminderScreen
          // Navigator.push(context, MaterialPageRoute(builder: (_) => CreateReminderScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}