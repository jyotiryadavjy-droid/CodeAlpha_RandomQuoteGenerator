
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const QuoteApp());
}

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Random Quote Generator',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const QuoteHomePage(),
    );
  }
}

class QuoteHomePage extends StatefulWidget {
  const QuoteHomePage({super.key});

  @override
  State<QuoteHomePage> createState() => _QuoteHomePageState();
}

class _QuoteHomePageState extends State<QuoteHomePage> {
  final Random random = Random();

  int currentIndex = 0;

  final List<Map<String, String>> quotes = [
    {
      'text': 'Believe you can and you are halfway there.',
      'author': 'Theodore Roosevelt',
    },
    {
      'text': 'Dream big and dare to fail.',
      'author': 'Norman Vaughan',
    },
    {
      'text': 'Stay hungry, stay foolish.',
      'author': 'Steve Jobs',
    },
    {
      'text': 'The future depends on what you do today.',
      'author': 'Mahatma Gandhi',
    },
    {
      'text': 'Success is the sum of small efforts.',
      'author': 'Robert Collier',
    },
    {
      'text': 'Great things take time.',
      'author': 'Unknown',
    },
  ];

  void newQuote() {
    setState(() {
      int nextIndex;
      do {
        nextIndex = random.nextInt(quotes.length);
      } while (nextIndex == currentIndex);

      currentIndex = nextIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0FF),

      appBar: AppBar(
        title: const Text('Daily Inspiration'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Card(
            elevation: 5,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(28),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.format_quote,
                    size: 55,
                    color: Colors.deepPurple,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    quotes[currentIndex]['text']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    '- ${quotes[currentIndex]['author']}',
                    style: const TextStyle(
                      fontSize: 17,
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  ElevatedButton.icon(
                    onPressed: newQuote,
                    icon: const Icon(Icons.refresh),
                    label: const Text('New Quote'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
