import 'package:flutter/material.dart';
import 'package:week3/screens/ride_pref/widgets/date_picker.dart';
import 'package:week3/screens/ride_pref/widgets/search_location_picker.dart';
import 'package:week3/screens/ride_pref/widgets/seat_picker.dart';
import 'package:week3/widgets/bla_button.dart';

import '../../../model/ride/locations.dart';
import '../../../model/ride_pref/ride_pref.dart';

///
/// A Ride Preference From is a view to select:
///   - A depcarture location
///   - An arrival location
///   - A date
///   - A number of seats
///
/// The form can be created with an existing RidePref (optional).
///
class RidePrefForm extends StatefulWidget {
  // The form can be created with an optional initial RidePref.
  final RidePref? initRidePref;

  const RidePrefForm({super.key, this.initRidePref});

  @override
  State<RidePrefForm> createState() => _RidePrefFormState();
}

class _RidePrefFormState extends State<RidePrefForm> {
  Location? departure;
  late DateTime departureDate;
  Location? arrival;
  late int requestedSeats;

  // ----------------------------------
  // Initialize the Form attributes
  // ----------------------------------

  @override
  void initState() {
    super.initState();
    // TODO
    departure = widget.initRidePref?.departure;
    arrival = widget.initRidePref?.arrival;
    departureDate = widget.initRidePref?.departureDate ?? DateTime.now();
    requestedSeats = widget.initRidePref?.requestedSeats ?? 1;
  }

  // ----------------------------------
  // Handle events
  // ----------------------------------
  void onDepartureChanged(Location? value) {
    setState(() => departure = value);
  }

  void onArrivalChanged(Location? value) {
    setState(() => arrival = value);
  }

  void onSeatchanged(int? value) {
    setState(() => requestedSeats = value!);
  }

  Future<void> onPickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: departureDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null){
    }
  }
  // ----------------------------------
  // Compute the widgets rendering
  // ----------------------------------
  Widget buildFormField() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Departure
          LocationPickerRow(
            label: "Leaving from",
            selectedLocation: departure,
            onLocationPicked: (loc) => setState(() => departure = loc),
          ),

          // Swap button
          IconButton(
            icon: const Icon(Icons.swap_vert, color: Colors.grey, size: 30),
            onPressed: () {
              setState(() {
                final temp = departure;
                departure = arrival;
                arrival = temp;
              });
            },
          ),
          // Arrival
          LocationPickerRow(
            label: "Going to",
            selectedLocation: arrival,
            onLocationPicked: (loc) => setState(() => arrival = loc),
          ),

          const Divider(height: 1, indent: 16, endIndent: 16),
          // Date
          DateRow(
            selectedDate: departureDate,
            onPickDate: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: departureDate,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (picked != null) {
                setState(() => departureDate = picked);
              }
            },
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),

          // Seats
          SeatsRow(
            selectedSeats: requestedSeats,
            onSeatsChanged: (value) {
              //callback function
              setState(() => requestedSeats = value);
            },
          ),
          // Search button
          BlaButton(onPressed: () {}),
        ],
      ),
    );
  }
  // ----------------------------------
  // Build the widgets
  // ----------------------------------
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [ 
          
        ]);
  }
}
