import 'package:flutter/material.dart';

class PrayerTimeWidget extends StatelessWidget {
  String prayerName;
  String prayerTime;

  PrayerTimeWidget({
    super.key,
    required this.prayerName,
    required this.prayerTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(Icons.access_alarm_rounded, color: Colors.white, size: 23),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              prayerName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Text(
            prayerTime,
            style: const TextStyle(color: Colors.white, fontSize: 19),
          ),
        ],
      ),
    );
  }
}
