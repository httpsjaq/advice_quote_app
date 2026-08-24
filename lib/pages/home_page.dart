import 'package:flutter/material.dart';

import '../api/advice_api.dart';
import '../api/quote_api.dart';

import '../widgets/advice_card.dart';
import '../widgets/quote_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String advice = 'Press the button to get advice.';

  String quote = 'Press the button to get a quote.';

  String author = '';

  bool isLoading = false;

  String selectedType = 'Advice';

  // Get Advice
  Future<void> loadAdvice() async {
    setState(() {
      isLoading = true;
    });

    try {
      final result = await AdviceApi.getAdvice();

      setState(() {
        advice = result;
      });
    } catch (e) {
      setState(() {
        advice = 'Unable to load advice.';
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  // Get Quote
  Future<void> loadQuote() async {
    setState(() {
      isLoading = true;
    });

    try {
      final result = await QuoteApi.getQuote();

      setState(() {
        quote = result['quote'] ?? '';
        author = result['author'] ?? '';
      });
    } catch (e) {
      setState(() {
        quote = 'Unable to load quote.';
        author = '';
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  // Generate
  void generate() {
    if (selectedType == 'Advice') {
      loadAdvice();
    } else {
      loadQuote();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        title: const Text(
          'Advice & Quote Generator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        centerTitle: true,

        backgroundColor: Colors.deepPurple,

        foregroundColor: Colors.white,
      ),

      // BODY
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            // TITLE
            const Text(
              'Daily Inspiration',

              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              'Get advice and inspiring quotes.',

              textAlign: TextAlign.center,

              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),

            const SizedBox(height: 25),

            // BUTTONS
            Row(
              children: [
                // ADVICE BUTTON
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedType = 'Advice';
                      });

                      loadAdvice();
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedType == 'Advice'
                          ? Colors.deepPurple
                          : Colors.grey.shade300,

                      foregroundColor: selectedType == 'Advice'
                          ? Colors.white
                          : Colors.black,
                    ),

                    child: const Text('💡 Advice'),
                  ),
                ),

                const SizedBox(width: 10),

                // QUOTE BUTTON
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedType = 'Quote';
                      });

                      loadQuote();
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedType == 'Quote'
                          ? Colors.deepPurple
                          : Colors.grey.shade300,

                      foregroundColor: selectedType == 'Quote'
                          ? Colors.white
                          : Colors.black,
                    ),

                    child: const Text('💬 Quote'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // CARD
            Expanded(
              child: Center(
                child: isLoading
                    ? const CircularProgressIndicator()
                    : selectedType == 'Advice'
                    ? AdviceCard(advice: advice)
                    : QuoteCard(quote: quote, author: author),
              ),
            ),

            const SizedBox(height: 20),

            // GENERATE BUTTON
            SizedBox(
              width: double.infinity,

              height: 55,

              child: ElevatedButton.icon(
                onPressed: isLoading ? null : generate,

                icon: const Icon(Icons.refresh),

                label: Text(
                  'Generate New $selectedType',

                  style: const TextStyle(fontSize: 17),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,

                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
