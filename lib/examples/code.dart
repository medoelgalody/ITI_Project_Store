import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Layout',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------------------------
                // Title
                // ---------------------------
                const Center(
                  child: Text(
                    'Profile Layout',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 65),

                // ---------------------------
                // Profile Header
                // ---------------------------
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 80,
                      backgroundColor: Color(0xFF2196F3),
                      child: Icon(
                        Icons.person,
                        size: 100,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 40),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Ahmed Ali',
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Flutter Developer',
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 65),

                // ---------------------------
                // Statistics
                // ---------------------------
                Row(
                  children: const [
                    Expanded(
                      child: StatCard(
                        number: '120',
                        title: 'Posts',
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: StatCard(
                        number: '450',
                        title: 'Followers',
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: StatCard(
                        number: '80',
                        title: 'Following',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 70),

                // ---------------------------
                // Skills Title
                // ---------------------------
                const Text(
                  'My Skills',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 40),

                // ---------------------------
                // Skills
                // ---------------------------
                const SkillBar(
                  title: 'Flutter',
                  width: 500,
                  color: Color(0xFF2196F3),
                ),

                const SizedBox(height: 25),

                const SkillBar(
                  title: 'Dart',
                  width: 400,
                  color: Color(0xFFFF9800),
                ),

                const SizedBox(height: 25),

                const SkillBar(
                  title: 'Firebase',
                  width: 300,
                  color: Color(0xFFF44336),
                ),

                const SizedBox(height: 65),

                // ---------------------------
                // Circles
                // ---------------------------
                SizedBox(
                  height: 320,
                  width: 350,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 320,
                          height: 320,
                          decoration: const BoxDecoration(
                            color: Color(0xFF90CAF9),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),

                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 220,
                          height: 220,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF9800),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),

                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF44336),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // ---------------------------
                // Buttons
                // ---------------------------
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 100,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4CAF50),
                            foregroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Call Me',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 30),

                    Expanded(
                      child: SizedBox(
                        height: 100,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF9C27B0),
                            foregroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Message',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ======================================================
// Stat Card
// ======================================================

class StatCard extends StatelessWidget {
  final String number;
  final String title;

  const StatCard({
    super.key,
    required this.number,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      color: const Color(0xFFD0D8DC),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// Skill Bar
// ======================================================

class SkillBar extends StatelessWidget {
  final String title;
  final double width;
  final Color color;

  const SkillBar({
    super.key,
    required this.title,
    required this.width,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 100,
      color: color,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 28,
          color: Colors.white,
        ),
      ),
    );
  }
}

