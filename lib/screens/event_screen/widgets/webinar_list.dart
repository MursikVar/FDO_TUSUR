import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:tusur_fdo/screens/event_screen/cubit/event_screen_cubit.dart';
import 'package:tusur_fdo/screens/event_screen/widgets/webinar_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WebinarList extends StatefulWidget {
  List<Webinars> list;
  WebinarList({required this.list});

  @override
  State<WebinarList> createState() => _WebinarListState();
}

class _WebinarListState extends State<WebinarList> {
  RefreshController _refreshController = RefreshController();

  void _onRefresh() async{
    BlocProvider.of<EventScreenCubit>(context).getData();
  }
  @override
  Widget build(BuildContext context) {
    if(_refreshController.isRefresh){
      _refreshController.refreshCompleted();
    }
    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      header: CustomHeader(
        builder: (context, state){
          return SizedBox(height: 55.w,child: Center(child: CupertinoActivityIndicator()));
        },
      ),
      child: widget.list.isNotEmpty ?  ListView.builder(
        itemCount: widget.list.length,
        itemBuilder: (BuildContext context, int index) {
          if(index == 0){
            return Padding(
              padding: EdgeInsets.only(top: 10.w),
              child: WebinarCard(model: widget.list[index]),
            );
          }else if(index == widget.list.length - 1){
            print("Kek");
            return Padding(
              padding: EdgeInsets.only(bottom: 20.w),
              child: WebinarCard(model: widget.list[index]),
            );
          }
          else{
            return WebinarCard(model: widget.list[index]);
          }
        },
      ) : Center(child: ProjectText(text: "Записей нет", color:ProjectColors.black, fontWeight: FontWeight.w800, fontSize: 14,),
    ));
  }
}
