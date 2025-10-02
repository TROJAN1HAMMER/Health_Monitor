import 'package:flutter/material.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  String _selectedLanguage = 'English';

  final List<String> _languages = [
    'English',
    'Hindi',
    'Tamil',
    'Telugu',
    'Kannada',
    'Malayalam',
    'Bengali',
    'Marathi',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Language'),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: _languages.length,
        padding: const EdgeInsets.all(16),
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          String language = _languages[index];
          return ListTile(
            title: Text(language),
            trailing: _selectedLanguage == language
                ? const Icon(Icons.check, color: Colors.green)
                : null,
            onTap: () {
              setState(() {
                _selectedLanguage = language;
              });
              // TODO: Save language selection to settings or storage
            },
          );
        },
      ),
    );
  }
}
