import 'package:evently/firebase/firebase_functions.dart';
import 'package:evently/models/task_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  List<String> categories = [
    'sport',
    'birthday',
    'book club',
    'exhibition',
    'meeting',
  ];
  int selectedCategoryIndex = 0;
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  var selectedDate = DateTime.now();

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
        title: Text('Add Event', style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'events/${categories[selectedCategoryIndex]}.png',
                  height: 193,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 12);
                  },
                  itemCount: categories.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategoryIndex = index;
                        });
                      },
                      child: Chip(
                        label: Text(
                          categories[index].toUpperCase(),
                          style: Theme.of(context).textTheme.displaySmall!
                              .copyWith(
                                color: index != selectedCategoryIndex
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.white,
                              ),
                        ),
                        backgroundColor: index == selectedCategoryIndex
                            ? Theme.of(context).colorScheme.primary
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 12),
              Text('Title', style: Theme.of(context).textTheme.displayMedium),
              SizedBox(height: 8),
              TextFormField(
                controller: title,
                decoration: InputDecoration(
                  hintText: 'Enter Event Name',
                  hintStyle: Theme.of(context).textTheme.bodyMedium,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Description',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              SizedBox(height: 8),
              TextFormField(
                maxLines: 3,
                controller: desc,
                decoration: InputDecoration(
                  hintText: 'Enter  Description',
                  hintStyle: Theme.of(context).textTheme.bodyMedium,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Icon(
                    Icons.calendar_month,
                    color: Theme.of(context).primaryColor,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Event Date : ',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      selectDateTime();
                    },
                    child: Text(
                      selectedDate.toString().substring(1, 10),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    TaskModel task = TaskModel(
                      userId: FirebaseAuth.instance.currentUser!.uid,
                      title: title.text,
                      description: desc.text,
                      date: selectedDate.millisecond,
                      category: categories[selectedCategoryIndex],
                    );
                    await FirebaseFunctions.createTask(task);
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Add Event',
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> selectDateTime() async {
    DateTime? chosenDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        final theme = Theme.of(context);
        return Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(
              primary: theme.colorScheme.primary,
              onPrimary: Colors.white, 
              surface: theme.colorScheme.surface, 
              onSurface: theme.colorScheme.primary, 
            ),
            dialogBackgroundColor: theme.colorScheme.surface,
          ),
          child: child!,
        );
      },
    );

    if (chosenDate != null) {
      setState(() {
        selectedDate = chosenDate;
      });
    }
  }
}
