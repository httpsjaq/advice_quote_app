import 'package:flutter/material.dart';

class AdviceCard extends StatelessWidget {
  final String advice;

  const AdviceCard({super.key, required this.advice});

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
            const Icon(Icons.lightbulb, size: 60, color: Colors.deepPurple),

            const SizedBox(height: 25),

            const Text(
              'Advice',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              advice,
              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
