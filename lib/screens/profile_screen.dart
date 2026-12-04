import 'package:flutter/material.dart';
import 'package:gunadarma_hackathon/models/upcycling_idea.dart';
import '/halaman_login.dart';

class ProfileScreen extends StatelessWidget {
  final List<UpcyclingIdea> savedIdeas;
  const ProfileScreen({super.key, required this.savedIdeas});

  @override
  Widget build(BuildContext context) {
    // Kode dari _renderProfileScreen()
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.green,
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text('My Profile', style: Theme.of(context).textTheme.titleMedium),
          Text('Eco Warrior Level 1 🌱',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 24),
          Card(
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const ListTile(
                      leading: Icon(Icons.settings), title: Text('Settings')),
                  const ListTile(
                      leading: Icon(Icons.help_outline),
                      title: Text('Help')),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text('Log Out'),
                    onTap: () {
                      // Aksi yang dilakukan saat item ditekan
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('💡 Saved Ideas',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          if (savedIdeas.isEmpty)
            const Text('You haven\'t saved any ideas yet.')
          else
            ...savedIdeas.map((idea) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Image.asset(idea.image,
                        width: 56, height: 56, fit: BoxFit.cover),
                    title: Text(idea.title),
                    subtitle: Text(idea.material),
                  ),
                ))
        ],
      ),
    );
  }
}
