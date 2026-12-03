import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// import '../model/post_model.dart';
import '../model/prayer_api.dart';
import '../widgets/prayer_time_tile.dart';

class PrayerTime extends StatefulWidget {
  PrayerTime({super.key});

  // List<PrayerApi> myList = [];

  @override
  State<PrayerTime> createState() => _PrayerTimeState();
}

class _PrayerTimeState extends State<PrayerTime> {
  Day? todayTime;
  bool isLoading = false;

  Future<void> getPrayerTime() async {
    showDialog(context: context, builder: (context){
      return Center(
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      );
    },
  );
    await Future.delayed(Duration(seconds: 2));
    String api = 'https://prayertime.info/api/pakistan/karachi.json';
    Uri url = Uri.parse(api);
    var response = await http.get(url);
    var prayer = prayerApiFromJson(response.body);
    todayTime = prayer.days?[0];
    setState(() {});
    Navigator.pop(context);
  }

  @override
  void initState() {
    Future.delayed(Duration.zero, getPrayerTime);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Prayer Time',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.search,
            color: Colors.white,
            size: 28,
          ),
        ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Karachi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Tue, 3 Nov 2026',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                  ),
                ),

                SizedBox(height: 72),

                PrayerTimeWidget(
                  prayerName: 'Fajr',
                  prayerTime: '${todayTime?.fajr ?? '--'}',
                ),

                PrayerTimeWidget(
                  prayerName: 'Sunrise',
                  prayerTime: '${todayTime?.sunrise ?? '--'}',
                ),

                PrayerTimeWidget(
                  prayerName: 'Dhuhr',
                  prayerTime: '${todayTime?.dhuhr ?? '--'}',
                ),

                PrayerTimeWidget(
                  prayerName: 'Asr',
                  prayerTime: '${todayTime?.asr ?? '--'}',
                ),

                PrayerTimeWidget(
                  prayerName: 'Maghrib',
                  prayerTime: '${todayTime?.maghrib ?? '--'}',
                ),

                PrayerTimeWidget(
                  prayerName: "Isha'A",
                  prayerTime: '${todayTime?.isha ?? '--'}',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
