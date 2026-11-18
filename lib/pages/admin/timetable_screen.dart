import 'package:flutter/material.dart';

/// One class/lecture block on the timetable
class TimetableEntry {
  final String courseCode;
  final String courseName;
  final String venue;
  final String lecturer;
  final String startTime; // e.g. "08:00"
  final String endTime; // e.g. "10:00"
  final int dayIndex; // 0 = Monday ... 6 = Sunday
  final Color color;

  TimetableEntry({
    required this.courseCode,
    required this.courseName,
    required this.venue,
    required this.lecturer,
    required this.startTime,
    required this.endTime,
    required this.dayIndex,
    this.color = Colors.indigo,
  });
}

class TimetableScreen extends StatefulWidget {
  final List<TimetableEntry> entries;
  final List<String> dayLabels;

  const TimetableScreen({
    super.key,
    required this.entries,
    this.dayLabels = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
  });

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  late int _selectedDay;

  @override
  void initState() {
    super.initState();
    // Default to today (Mon=0 ... Sun=6); fall back to Monday on weekends
    final today = DateTime.now().weekday - 1; // 0..6
    _selectedDay = today < widget.dayLabels.length ? today : 0;
  }

  List<TimetableEntry> get _dayEntries {
    final list = widget.entries
        .where((e) => e.dayIndex == _selectedDay)
        .toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Timetable'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Day selector strip
          Container(
            color: theme.colorScheme.primary,
            padding: const EdgeInsets.only(bottom: 14),
            child: SizedBox(
              height: 64,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: widget.dayLabels.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final selected = index == _selectedDay;
                  final count =
                      widget.entries.where((e) => e.dayIndex == index).length;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDay = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 56,
                      decoration: BoxDecoration(
                        color: selected ? Colors.white : Colors.white24,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.dayLabels[index],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: selected
                                  ? theme.colorScheme.primary
                                  : Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: count > 0
                                  ? (selected
                                      ? theme.colorScheme.primary
                                      : Colors.white)
                                  : Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Schedule for selected day
          Expanded(
            child: _dayEntries.isEmpty
                ? _EmptyDay(day: widget.dayLabels[_selectedDay])
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    itemCount: _dayEntries.length,
                    itemBuilder: (context, index) {
                      final entry = _dayEntries[index];
                      final isLast = index == _dayEntries.length - 1;
                      return _TimelineCard(entry: entry, isLast: isLast);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  final TimetableEntry entry;
  final bool isLast;

  const _TimelineCard({required this.entry, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time column
          SizedBox(
            width: 56,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.startTime,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  entry.endTime,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
          // Timeline dot + line
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: entry.color,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: entry.color.withOpacity(0.4),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: Colors.grey.shade300,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          // Card content
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border(left: BorderSide(color: entry.color, width: 4)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          entry.courseName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: entry.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          entry.courseCode,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: entry.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.room_outlined, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text(entry.venue,
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                      const SizedBox(width: 14),
                      Icon(Icons.person_outline, size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          entry.lecturer,
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyDay extends StatelessWidget {
  final String day;
  const _EmptyDay({required this.day});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event_available, size: 56, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          Text(
            'No classes on $day',
            style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

/// Example usage
class TimetableDemo extends StatelessWidget {
  const TimetableDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final demoEntries = [
      TimetableEntry(
        courseCode: 'EDUF 1202',
        courseName: 'Contemporary & Emerging Issues in Education',
        venue: 'LT 3',
        lecturer: 'Dr. Phiri',
        startTime: '08:00',
        endTime: '10:00',
        dayIndex: 0,
        color: Colors.indigo,
      ),
      TimetableEntry(
        courseCode: 'CSC 2105',
        courseName: 'Multimedia Systems',
        venue: 'Comp Lab 2',
        lecturer: 'Mr. Banda',
        startTime: '10:30',
        endTime: '12:30',
        dayIndex: 0,
        color: Colors.teal,
      ),
      TimetableEntry(
        courseCode: 'GEN 1101',
        courseName: 'Gender Issues',
        venue: 'LT 1',
        lecturer: 'Dr. Mvula',
        startTime: '14:00',
        endTime: '16:00',
        dayIndex: 2,
        color: Colors.orange,
      ),
    ];

    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: TimetableScreen(entries: demoEntries),
    );
  }
}
