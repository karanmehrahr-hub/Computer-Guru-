
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> lessons = const [
    {
      'title': 'Computer Basics',
      'subtitle': 'Learn computer fundamentals',
      'icon': Icons.computer,
    },
    {
      'title': 'Computer Hardware',
      'subtitle': 'Explore computer parts',
      'icon': Icons.memory,
    },
    {
      'title': 'CPU Learning',
      'subtitle': 'Understand CPU',
      'icon': Icons.developer_board,
    },
    {
      'title': '3D Learning Lab',
      'subtitle': 'Explore technology in 3D',
      'icon': Icons.view_in_ar,
    },
    {
      'title': 'Software Learning',
      'subtitle': 'Learn apps and programs',
      'icon': Icons.apps,
    },
    {
      'title': 'Video Lessons',
      'subtitle': 'Learn through videos',
      'icon': Icons.play_circle_fill,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('COMPUTER GURU'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0B1D33),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF123B60),
                      Color(0xFF241B50),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.computer,
                      size: 55,
                      color: Colors.cyanAccent,
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Welcome to Computer Guru',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Learn Computers. Explore Technology. '
                      'Build Your Future.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Explore Learning',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: lessons.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  final lesson = lessons[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${lesson['title']} - Coming Soon!',
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10243A),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.cyanAccent.withOpacity(0.25),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            lesson['icon'] as IconData,
                            size: 42,
                            color: Colors.cyanAccent,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            lesson['title'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            lesson['subtitle'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white60,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 25),
              const Center(
                child: Text(
                  'Computer Guru — Learn Today, Lead Tomorrow!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 13,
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
