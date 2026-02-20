import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'agenda_controller.dart';
import '../models/agenda_model.dart';

class AgendaFormDialog extends GetView<AgendaController> {
  final bool isEditing;
  final Agenda? agenda;

  const AgendaFormDialog({required this.isEditing, this.agenda, super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isEditing ? 'Edit Agenda' : 'Add Agenda'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller.titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (pickedDate != null) {
                  TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (pickedTime != null) {
                    DateTime dateTime = DateTime(
                      pickedDate.year,
                      pickedDate.month,
                      pickedDate.day,
                      pickedTime.hour,
                      pickedTime.minute,
                    );
                    controller.dateTimeController.text = dateTime
                        .toIso8601String();
                  }
                }
              },
              child: TextField(
                controller: controller.dateTimeController,
                enabled: false,
                decoration: InputDecoration(
                  labelText: 'Date & Time',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => DropdownButton<String>(
                value: controller.selectedPriority.value,
                isExpanded: true,
                items:
                    const [
                          DropdownMenuItem(
                            value: 'low',
                            child: Text('Low Priority'),
                          ),
                          DropdownMenuItem(
                            value: 'medium',
                            child: Text('Medium Priority'),
                          ),
                          DropdownMenuItem(
                            value: 'high',
                            child: Text('High Priority'),
                          ),
                        ]
                        .map(
                          (item) => DropdownMenuItem(
                            value: item.value,
                            child: item.child,
                          ),
                        )
                        .toList(),
                onChanged: (value) {
                  if (value != null) {
                    controller.selectedPriority.value = value;
                  }
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        TextButton(
          onPressed: () async {
            if (isEditing && agenda != null) {
              await controller.updateAgenda(agenda!);
            } else {
              await controller.saveAgenda();
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
