import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/edit_event_screen.dart';
import 'package:evently/models/task_model.dart';
import 'package:flutter/material.dart';

class EventDetails extends StatelessWidget {
  final TaskModel task;
  EventDetails({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(
          'Event details',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditEventScreen(event: task),
                ),
              );
            },
            icon: Icon(
              Icons.edit,
              color: Theme.of(context).colorScheme.primary,
              size: 28,
            ),
          ),
          IconButton(
            onPressed: () async {
              bool confirm = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(
                    'Delete Event',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  content: Text(
                    'Are you sure you want to delete this event?',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(
                        'Delete',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
              if (confirm) {
                await FirebaseFirestore.instance
                    .collection('tasks')
                    .doc(task.id)
                    .delete();
                Navigator.pop(context);
              }
            },
            icon: Icon(Icons.delete, color: Colors.red, size: 28),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'events/${task.category}.png',
                fit: BoxFit.cover,
                height: 193,
              ),
            ),
            SizedBox(height: 20),
            Text(task.title, style: Theme.of(context).textTheme.displayMedium),
            SizedBox(height: 24),
            Container(
              width: double.infinity,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color.fromARGB(255, 237, 235, 235),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.calendar_month_outlined),
                    SizedBox(width: 15),
                    Column(
                      children: [
                        Text(
                          DateTime.fromMillisecondsSinceEpoch(
                            task.date,
                          ).toString(),
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Description ',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color.fromARGB(255, 237, 235, 235),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  task.description,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
