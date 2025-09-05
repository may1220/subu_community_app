import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MemberListLoadingWidget extends StatelessWidget {
  const MemberListLoadingWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView.builder(
        itemCount: 15,
        itemBuilder: (context, index) {
          return const ListTile(
            leading: CircleAvatar(radius: 30),
            title: Text('...........................'),
            subtitle: Text('...................'),
          );
        },
      ),
    );
  }
}
