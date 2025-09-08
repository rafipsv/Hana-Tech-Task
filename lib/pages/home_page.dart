import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hana_tech_task/widgets/bottom_action_bar.dart';
import 'package:hana_tech_task/widgets/custom_appabar.dart';
import 'package:hana_tech_task/widgets/lifelogs_widget.dart';
import 'package:hana_tech_task/widgets/mood_widget.dart';
import 'package:hana_tech_task/widgets/person_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Map<String, String> lifeLogs = {
    'age': '38',
    'log':
        'My whole life felt like it was defined by my name. Slaughter. On the football field, that\'s who I was. From a kid in Colorado to a champion at Alabama and then a superstar for the Chicago Bears, my life was a highlight reel of hard hits and roaring crowds. I earned the massive contracts, won the Super Bowl, and lived the celebrity life for a while. I thought that was everything.',
  };

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          children: [
            CustomAppBar(),
            PersonWidget(),
            SizedBox(height: 5.h),
            LifeLogsWidget(lifeLogs: lifeLogs),
            BottomActionBar(),
            SizedBox(height: 10.h),
            MoodWidget(),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
