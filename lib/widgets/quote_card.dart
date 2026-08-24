import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  final String quote;
  final String author;

  const QuoteCard({super.key, required this.quote, required this.author});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      child: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(Icons.format_quote, size: 60, color: Colors.deepPurple),

            const SizedBox(height: 25),

            const Text(
              'Quote',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              '"$quote"',

              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 21,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              '- $author',

              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
