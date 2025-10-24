import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('More options clicked')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Search clicked')));
            },
          ),
        ],
      ),

      body: Column(
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage('assets/profile/prof1.jpg'),
            ),
            title: const Text('IShowSpeed Sent you Friend request'),
            subtitle: const Text('2 hours ago'),
            trailing: const Icon(Icons.more_vert),
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage('assets/profile/prof3.jpg'),
            ),
            title: const Text('Lady Gaga wants to message you'),
            subtitle: const Text('5 hours ago'),
            trailing: const Icon(Icons.more_vert),
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage('assets/profile/prof5.jpg'),
            ),
            title: const Text('Jordan Clarkson commented on post'),
            subtitle: const Text('5 hours ago'),
            trailing: const Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}
