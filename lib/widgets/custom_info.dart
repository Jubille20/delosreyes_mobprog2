import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:delosreyes_mobprog/widgets/custom_text.dart";

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageAssetPath,
    this.imageNetworkUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? imageAssetPath;
  final String? imageNetworkUrl;

  @override
  Widget build(BuildContext context) {
    final asset = imageAssetPath?.trim() ?? '';
    final network = imageNetworkUrl?.trim() ?? '';
    final Widget avatarImage;

    if (asset.isNotEmpty) {
      avatarImage = Image.asset(
        asset,
        width: 44,
        height: 44,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _avatarFallback(),
      );
    } else if (network.isNotEmpty) {
      avatarImage = Image.network(
        network,
        width: 44,
        height: 44,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _avatarFallback(),
      );
    } else {
      avatarImage = _avatarFallback();
    }

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.grey[200],
            child: ClipOval(
              child: SizedBox(width: 44, height: 44, child: avatarImage),
            ),
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Post: $post',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }

  Widget _avatarFallback() {
    return Container(
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: const Icon(Icons.person, color: Colors.grey),
    );
  }
}
