import 'package:flutter/cupertino.dart';
import 'package:oasisnow/config/extensions/size_extension.dart';

Widget buildInfiniteList(ScrollController controller , List<String> imagesList , BuildContext context) {
  return SizedBox(
    height: context.screenHeight * 0.22,
    child: ListView.separated(
      separatorBuilder: (context , index) {
        return const SizedBox(width: 5,);
      },
      controller: controller,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final imagePath = imagesList[index % imagesList.length];
        return Container(
          width: context.screenWidth * 0.35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
      itemCount: 20,
    ),
  );
}