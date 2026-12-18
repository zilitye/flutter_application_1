import 'package:flutter/material.dart';

import 'package:flutter_application_1/components/block.dart';
import 'package:flutter_application_1/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget bottomNavigationBar;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.bottomNavigationBar,
  });

  void doSomething() {
    // print bla
    print("Bla bla");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu),
        ),
        backgroundColor: const Color(0xFF5AA9E6),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFFFAFAFA),
          ),
        ),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Profile Picture
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(
                  'assets/images/107060584_p0_master1200.jpg',
                ),
              ),

              const SizedBox(height: 10),

              // Name
              const Text(
                'Tye Zi Li',
                style: TextStyle(
                  fontSize: 24,
                ),
              ),

              const SizedBox(height: 10),

              // Student Tag
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEFEF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school,
                      size: 11,
                      color: Color(0xFF66757F),
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Student',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF66757F),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: MoodSelector(),
              ),

              const SizedBox(height: 28),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    Block(
                      'Artwork 1',
                      'assets/images/109579150_p0_master1200.jpg',
                      number: 1,
                    ),
                    Block(
                      'Artwork 2',
                      'assets/images/134555759_p0_master1200.jpg',
                      number: 2,
                    ),
                    Block(
                      'Artwork 3',
                      'assets/images/135140905_p0_master1200.jpg',
                      number: 3,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
