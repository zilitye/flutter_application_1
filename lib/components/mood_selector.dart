import 'package:flutter/material.dart';

class MoodItem {
  final String emotion;
  final Color color;
  final IconData icon;

  const MoodItem({
    required this.emotion,
    required this.color,
    required this.icon,
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({
    super.key,
    this.onMoodSelected,
  });

  final ValueChanged<MoodItem>? onMoodSelected;

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  final List<MoodItem> moodItems = const [
    MoodItem(
      emotion: 'Very sad',
      color: Color(0xFFBB73F2),
      icon: Icons.sentiment_very_dissatisfied,
    ),
    MoodItem(
      emotion: 'Sad',
      color: Color(0xFFFF913A),
      icon: Icons.sentiment_dissatisfied,
    ),
    MoodItem(
      emotion: 'Neutral',
      color: Color(0xFFB78A61),
      icon: Icons.sentiment_neutral,
    ),
    MoodItem(
      emotion: 'Happy',
      color: Color(0xFFFFC21C),
      icon: Icons.sentiment_satisfied,
    ),
    MoodItem(
      emotion: 'Very happy',
      color: Color(0xFF9FB768),
      icon: Icons.sentiment_very_satisfied,
    ),
  ];

  int selectedMoodIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: LayoutBuilder(
              builder: (context, constraints) {
                const selectorHeight = 68.0;
                const markerSize = 54.0;
                final segmentWidth = constraints.maxWidth / moodItems.length;
                final markerLeft =
                    (segmentWidth * (selectedMoodIndex + 0.5) - markerSize / 2)
                        .clamp(0.0, constraints.maxWidth - markerSize)
                        .toDouble();

                return SizedBox(
                  height: selectorHeight,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 0,
                        right: 0,
                        top: 12,
                        bottom: 12,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1A000000),
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        top: 12,
                        bottom: 12,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Material(
                            color: Colors.transparent,
                            child: Row(
                              children: [
                                for (
                                  var index = 0;
                                  index < moodItems.length;
                                  index++
                                )
                                  Expanded(
                                    child: Semantics(
                                      button: true,
                                      selected: selectedMoodIndex == index,
                                      label: moodItems[index].emotion,
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            selectedMoodIndex = index;
                                          });
                                          widget.onMoodSelected?.call(
                                            moodItems[index],
                                          );
                                        },
                                        child: SizedBox.expand(
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              Icon(
                                                moodItems[index].icon,
                                                size: 20,
                                                color: const Color(0xFFD5D5D5),
                                              ),
                                              if (index < moodItems.length - 1)
                                                Positioned(
                                                  right: 0,
                                                  top: 14,
                                                  bottom: 14,
                                                  child: Container(
                                                    width: 2,
                                                    color: const Color(
                                                      0xFFE9E9E9,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        left: markerLeft,
                        top: (selectorHeight - markerSize) / 2,
                        child: IgnorePointer(
                          child: Container(
                            width: markerSize,
                            height: markerSize,
                            decoration: BoxDecoration(
                              color: moodItems[selectedMoodIndex].color,
                              shape: BoxShape.circle,
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x1A000000),
                                  blurRadius: 6,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              moodItems[selectedMoodIndex].icon,
                              size: 29,
                              color: const Color(0xFF563B30),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
