import 'package:flutter/material.dart';

class DeveloperScreen extends StatelessWidget {
  const DeveloperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('О разработчике')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text('ФИО'),
              subtitle: Text('Гриценко Ева Анатольевна'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.school),
              title: Text('Группа'),
              subtitle: Text('ИСТУ-23'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.email),
              title: Text('Почта'),
              subtitle: Text('evagricenko46684@gmail.com'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.telegram),
              title: Text('Telegram'),
              subtitle: Text('@gvchkq'),
            ),
          ),
        ],
      ),
    );
  }
}