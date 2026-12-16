import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationWidgets extends StatelessWidget {
  const NotificationWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: Icon(Icons.notifications, color: Colors.blue),
          ),
          title: Text(
            'Title',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text('Tap to view details • 5 minutes ago'),
          trailing: Icon(Icons.circle, color: Colors.blue, size: 10),
          onTap: () {},
        ),
      ),
    );
  }
}
