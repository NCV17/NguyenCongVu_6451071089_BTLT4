import 'package:flutter/material.dart';

class IncomeSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const IncomeSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Mức thu nhập',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              'Mức: ${value.toInt()} tr VND',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 30, // Assuming 30 is the max based on the image sequence
          divisions: 30,
          label: '${value.toInt()} tr VND',
          activeColor: const Color(0xFF145353),
          inactiveColor: Colors.teal.shade100,
          onChanged: onChanged,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
              Text('10\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
              Text('20\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
              Text('30\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }
}
