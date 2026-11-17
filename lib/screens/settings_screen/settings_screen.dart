import 'package:eticon_api/eticon_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/singletons/push_st.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProjectAppbar(
        title: "Настройки",
        isLeading: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
        child: Column(
          children: [
            BaseContainer(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ProjectText(
                      text: "Получать push-уведомления",
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    FlutterSwitch(
                      value: PushST.instance.push!,
                      onToggle: (val) {
                        setState(() {
                          PushST.instance.setPush(val);
                          sendPushSetting(val);
                        });
                      },
                      height: 17.5.w,
                      width: 35.w,
                      activeColor: ProjectColors.blue,
                      inactiveColor: const Color.fromRGBO(229, 229, 229, 1),
                      padding: 2.w,
                      toggleSize: 14.w,
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10.w,
            ),
            BaseContainer(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ProjectText(
                      text: "Версия приложения",
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    ProjectText(
                      text: "1.0.1",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  void sendPushSetting(bool status) async {
    await Api.post(
        'settings-change',
        isAuth: true,
        testMode: true,
        body: {"is_push": status});
  }
}
