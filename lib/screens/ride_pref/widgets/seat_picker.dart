import 'package:flutter/material.dart';

class SeatPickerScreen extends StatefulWidget {
  final int initialSeats;

  const SeatPickerScreen({super.key, required this.initialSeats});

  @override
  State<SeatPickerScreen> createState() => _SeatPickerScreenState();
}

class _SeatPickerScreenState extends State<SeatPickerScreen> {
  late int localSeats;

  @override
  void initState() {
    super.initState();
    localSeats = widget.initialSeats;
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF0066FF);
    const Color darkNavy = Color(0xFF001B3D);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: primaryBlue, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Number of seats to book",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: darkNavy,
              ),
            ),
            const Spacer(flex: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircleBtn(
                  icon: Icons.remove,
                  color: localSeats > 1 ? primaryBlue : Colors.grey.shade300,
                  onTap: localSeats > 1
                      ? () => setState(() => localSeats--)
                      : null,
                ),

                Text(
                  "$localSeats",
                  style: const TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.w900,
                    color: darkNavy,
                  ),
                ),

                _buildCircleBtn(
                  icon: Icons.add,
                  color: primaryBlue,
                  onTap: () => setState(() => localSeats++),
                ),
              ],
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryBlue,
        shape: const CircleBorder(),
        onPressed: () => Navigator.pop(context, localSeats), // Returns value
        child: const Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }

  Widget _buildCircleBtn({
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 2),
        ),
        child: Icon(icon, color: color, size: 35),
      ),
    );
  }
}

class SeatsRow extends StatelessWidget {
  final int selectedSeats;
  final ValueChanged<int> onSeatsChanged;

  const SeatsRow({
    super.key,
    required this.selectedSeats,
    required this.onSeatsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.person_outline, color: Colors.grey),
      title: Text(
        "$selectedSeats ${selectedSeats == 1 ? 'Seat' : 'Seats'}",
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () async {
        final int? result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SeatPickerScreen(initialSeats: selectedSeats),
          ),
        );

        if (result != null) {
          onSeatsChanged(result);
        }
      },
    );
  }
}
