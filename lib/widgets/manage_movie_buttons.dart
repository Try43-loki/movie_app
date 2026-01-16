import 'package:flutter/material.dart';

class ManageMovieButtons extends StatelessWidget {
  const ManageMovieButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final buttons = [
      {'icon': Icons.search, 'label': 'Search'},
      {'icon': Icons.schedule, 'label': 'Schedule'},
      {'icon': Icons.meeting_room, 'label': 'Room'},
      {'icon': Icons.view_list, 'label': 'View all'},
      {'icon': Icons.add, 'label': 'Add'},
      {'icon': Icons.edit, 'label': 'Update'},
      {'icon': Icons.delete, 'label': 'Delete'},
      {'icon': Icons.more_horiz, 'label': 'More'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const Text(
                'Manage Movie',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 100,
                height: 2,
                color: Colors.black,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: buttons.length,
            itemBuilder: (context, index) {
              return Container(
                width: 90,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.deepOrange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        buttons[index]['icon'] as IconData,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      buttons[index]['label'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
