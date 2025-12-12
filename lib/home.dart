import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<String> arabicLetters = [
    'ا',
    'ب',
    'ت',
    'ث',
    'ج',
    'ح',
    'خ',
    'د',
    'ذ',
    'ر',
    'ز',
    'س',
    'ش',
    'ص',
    'ض',
    'ط',
    'ظ',
    'ع',
    'غ',
    'ف',
    'ق',
    'ك',
    'ل',
    'م',
    'ن',
    'ه',
    'و',
    'ي',
  ];

  final Set<int> completedLetters = {0, 1, 2};

  void _handleLetterTap(int index) {
    final isAccessible = index == 0 || completedLetters.contains(index - 1);
    if (isAccessible && !completedLetters.contains(index)) {
      setState(() {
        completedLetters.add(index);
      });
    }
  }

  double _getOffset(int index) {
    if (index % 3 == 0) return 0;
    if (index % 3 == 1) return -40;
    return 40;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6EE7B7), Color(0xFF5EEAD4), Color(0xFF67E8F9)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: const [
                    Text(
                      'Alphabet',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF374151)),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontSize: 18, color: Color(0xFF4B5563), fontFamily: 'serif'),
                    ),
                  ],
                ),
              ),

              // Scrollable Letter Path
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...List.generate(arabicLetters.length, (index) {
                        final letter = arabicLetters[index];
                        final isCompleted = completedLetters.contains(index);
                        final isAccessible = index == 0 || completedLetters.contains(index - 1);
                        final offset = _getOffset(index);

                        return Column(
                          children: [
                            // Connecting Line
                            if (index > 0) Container(width: 2, height: 24, color: Colors.white.withOpacity(0.4)),

                            // Letter Circle
                            Transform.translate(
                              offset: Offset(offset, 0),
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () => _handleLetterTap(index),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isCompleted ? const Color(0xFF10B981) : Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: isCompleted
                                                ? const Color(0xFF10B981).withOpacity(0.4)
                                                : Colors.black.withOpacity(0.1),
                                            blurRadius: isCompleted ? 20 : 10,
                                            spreadRadius: isCompleted ? 2 : 0,
                                          ),
                                        ],
                                      ),
                                      child: Stack(
                                        children: [
                                          Center(
                                            child: Opacity(
                                              opacity: isAccessible ? 1.0 : 0.5,
                                              child: Text(
                                                letter,
                                                style: TextStyle(
                                                  fontSize: 32,
                                                  fontWeight: FontWeight.bold,
                                                  color: isCompleted ? Colors.white : const Color(0xFF374151),
                                                  fontFamily: 'serif',
                                                ),
                                              ),
                                            ),
                                          ),

                                          // Checkmark
                                          if (isCompleted)
                                            Positioned(
                                              top: -2,
                                              right: -2,
                                              child: Container(
                                                width: 28,
                                                height: 28,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
                                                ),
                                                child: const Icon(Icons.check, color: Color(0xFF10B981), size: 20),
                                              ),
                                            ),

                                          if (!isAccessible)
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Colors.grey.withOpacity(0.8),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Center(child: Text('🔒', style: TextStyle(fontSize: 24))),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 8),
                                  Text(
                                    '${index + 1}',
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF6B7280)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }),

                      // Bottom Section
                      const SizedBox(height: 40),
                      const Text(
                        'Complete all the tasks before\nmoving to the main section',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFF4B5563), fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          elevation: 8,
                        ),
                        child: const Text(
                          'Start section',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
