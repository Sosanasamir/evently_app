import 'package:evently/models/task_model.dart';
import 'package:evently/providers/home_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  const EditEventScreen({super.key, required this.event});
  final TaskModel event;

  @override
  State<EditEventScreen> createState() => EditEventScreenState();
}

class EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController titleController;
  late TextEditingController descController;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.event.title);
    descController = TextEditingController(text: widget.event.description);

    selectedDate = DateTime.fromMillisecondsSinceEpoch(widget.event.date);

    final provider = context.read<HomePageProvider>();
    final index = provider.categories.indexOf(widget.event.category);
    provider.selectedCategoryIndex = index != -1 ? index : 0;
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomePageProvider>();
    final int _selectedIndex =
        (provider.selectedCategoryIndex >= 0 &&
            provider.selectedCategoryIndex < provider.categories.length)
        ? provider.selectedCategoryIndex
        : 0;
    String categoryImage = 'events/${provider.categories[_selectedIndex]}.png';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 24),
        ),
        title: Text('Edit event', style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: Container(
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    categoryImage,
                    fit: BoxFit.cover,
                    height: 193,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 193,
                      color: Colors.grey.shade200,
                      child: Icon(Icons.event, size: 48, color: Colors.grey),
                    ),
                  ),
                ),

                SizedBox(
                  height: 50,
                  child: ListView.separated(
                    separatorBuilder: (_, index) => SizedBox(width: 12),
                    itemCount: provider.categories.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          provider.changeCategory(index);
                        },
                        child: Chip(
                          label: Text(
                            provider.categories[index].toUpperCase(),
                            style: Theme.of(context).textTheme.displaySmall!
                                .copyWith(
                                  color: index != provider.selectedCategoryIndex
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.white,
                                ),
                          ),
                          backgroundColor:
                              index == provider.selectedCategoryIndex
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.surface,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 24),
                Text('Date', style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(height: 10),
                InkWell(
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (pickedDate != null) {
                      setState(() => selectedDate = pickedDate);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color.fromARGB(255, 237, 235, 235),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        Icon(Icons.calendar_month_outlined),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24),
                Text('Title', style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                  ),
                  child: TextFormField(
                    controller: titleController,
                    keyboardType: TextInputType.text,
                    style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(14, 58, 153, 1),
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(14, 58, 153, 1),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 24),
                Text(
                  'Description',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                  ),
                  child: TextFormField(
                    controller: descController,
                    keyboardType: TextInputType.multiline,
                    maxLines: 4,
                    style: TextStyle(color: Color.fromRGBO(14, 58, 153, 1)),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color.fromRGBO(14, 58, 153, 0.05),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(14, 58, 153, 1),
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(14, 58, 153, 1),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(14, 58, 153, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () async {
                      widget.event.title = titleController.text.trim();
                      widget.event.description = descController.text.trim();
                      widget.event.category =
                          provider.categories[_selectedIndex];
                      widget.event.date = selectedDate.millisecondsSinceEpoch;
                      await provider.updateTask(widget.event);
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Update event',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
