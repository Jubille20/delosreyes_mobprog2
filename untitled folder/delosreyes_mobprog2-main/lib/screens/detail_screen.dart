import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_image.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
    this.assetPath,
    this.networkUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  final String? assetPath;
  final String? networkUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int numOfLikes;

  @override
  void initState() {
    super.initState();
    numOfLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    (widget.profileImageUrl.isEmpty)
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage: NetworkImage(
                              widget.profileImageUrl,
                            ),
                          ), // CircleAvatar
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ), // CustomText
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ), // Icon
                          ],
                        ), // Row
                      ],
                    ), // Column
                    Spacer(),
                    Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ), // Row
              ), // Container
              SizedBox(height: ScreenUtil().setHeight(15)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: CustomText(
                    text: widget.postContent,
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              if (widget.assetPath?.isNotEmpty == true ||
                  widget.networkUrl?.isNotEmpty == true ||
                  widget.imageUrl.isNotEmpty)
                PostImage(
                  assetPath: widget.assetPath,
                  networkUrl: widget.networkUrl?.isNotEmpty == true
                      ? widget.networkUrl
                      : widget.imageUrl,
                ),
              Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ), // EdgeInsets.symmetric
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          numOfLikes++;
                        });
                      },
                      icon: Icon(
                        Icons.thumb_up_alt_outlined,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ), // Icon
                      label: CustomText(
                        text: (numOfLikes == 0)
                            ? 'Like'
                            : numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ), // CustomText
                    ), // TextButton.icon
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ), // Icon
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ), // CustomText
                    ), // TextButton.icon
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ), // Icon
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ), // CustomText
                    ), // TextButton.icon
                  ],
                ), // Row
              ), // Container
            ],
          ), // Column
        ), // SingleChildScrollView
      ), // Container
    ); // Scaffold
  }
}
