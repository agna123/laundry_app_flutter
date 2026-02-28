import 'package:flutter/material.dart';
import 'package:laundry_app/checkout.dart';
import 'package:laundry_app/pickup_provider.dart';
import 'package:provider/provider.dart';



class Pickup extends StatelessWidget {


  final List<Map<String, String>> dates = const [
    {"day": "Sun", "date": "11"},
    {"day": "Mon", "date": "12"},
    {"day": "Tue", "date": "13"},
    {"day": "Wed", "date": "14"},
    {"day": "Thu", "date": "15"},
  ];

  final List<String> timeSlots = const [
    "08:00 AM", "08:30 AM", "09:00 AM", "09:30 AM",
    "10:00 AM", "10:30 AM", "11:00 AM", "11:30 AM",
    "12:00 PM", "12:30 PM", "01:00 PM", "01:30 PM",
    "02:00 PM", "02:30 PM", "03:00 PM", "03:30 PM",
    "04:00 PM", "04:30 PM", "05:00 PM", "05:30 PM",
    "06:00 PM", "06:30 PM", "07:00 PM", "07:30 PM",
  ];

  @override
  Widget build(BuildContext context) {
    final pickup = Provider.of<PickupProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Pickup Slot")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text("When should the Order Pick?",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: List.generate(dates.length, (index) {
                final isSelected = pickup.selectedDateIndex == index;

                return ChoiceChip(
                  label: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(dates[index]["day"]!),
                      Text(dates[index]["date"]!),
                    ],
                  ),
                  selected: isSelected,
                  onSelected: (_) {
                    pickup.selectDate(
                      index,
                      "${dates[index]["day"]} ${dates[index]["date"]}",
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 20),

            const Text("Select Time Slot",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Expanded(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(timeSlots.length, (index) {
                  final isSelected = pickup.selectedTimeIndex == index;

                  return ChoiceChip(
                    label: Text(timeSlots[index]),
                    selected: isSelected,
                    onSelected: (_) {
                      pickup.selectTime(index, timeSlots[index]);
                    },
                  );
                }),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: pickup.isComplete
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>  Checkout(),
                    ),
                  );
                }
                    : null,
                child: const Text("Proceed to Checkout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}