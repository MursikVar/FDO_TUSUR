import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/screens/event_screen/cubit/event_screen_cubit.dart';

import 'exam_card.dart';
import 'news_card.dart';


class NewsList extends StatefulWidget {
  List<News> list;
  String urlNews;

  NewsList({required this.list, required this.urlNews});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {

  int newsLength = 10;

  RefreshController _refreshController = RefreshController();

  void _onRefresh() async {
    BlocProvider.of<EventScreenCubit>(context).getData();
  }

  void _onLoading() async {
    print('loading');
    setState(() {
      newsLength += 10;
    });
    WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
      _refreshController.loadComplete();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_refreshController.isRefresh) {
      _refreshController.refreshCompleted();
    }
    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      onLoading: _onLoading,
      enablePullUp: true,
      header: CustomHeader(
        builder: (context, state) {
          return SizedBox(
              height: 55.w, child: Center(child: CupertinoActivityIndicator()));
        },
      ),
      footer: CustomFooter(
        builder: (context, state) {
          return SizedBox(height: 100.w,
              child: Center(child: CupertinoActivityIndicator()));
        },
      ),
      child: widget.list.isNotEmpty ? ListView.builder(
        itemCount: newsLength >= widget.list.length
            ? widget.list.length
            : newsLength,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return Padding(
              padding: EdgeInsets.only(top: 10.w),
              child: NewsCard(model: widget.list[index], urlNews: widget.urlNews,),
            );
          } else if (index == widget.list.length - 1) {
            return Padding(
              padding: EdgeInsets.only(bottom: 20.w),
              child: NewsCard(model: widget.list[index], urlNews: widget.urlNews),
            );
          }
          else {
            return NewsCard(model: widget.list[index], urlNews: widget.urlNews);
          }
        },
      )  : Center(child: ProjectText(text: "Записей нет", color:ProjectColors.black, fontWeight: FontWeight.w800, fontSize: 14,),)
    );
  }
}
