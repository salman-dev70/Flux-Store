import 'package:flutter/material.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';

class TopCollectionsWidget extends StatelessWidget {
  const TopCollectionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 35.0, right: 35.0),
          child: Row(
            children: [
              Text(
                StringResources.topCollection,
                style: TextStyle(
                  fontSize: 25,
                  fontFamily: 'ProductSans',

                  color: Colors.black,
                ),
              ),
              Spacer(),
              Text(
                StringResources.showall,
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'ProductSans',
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        Image.asset(ImagesPath.banner1),
        SizedBox(height: 5),
        Image.asset(ImagesPath.banner2),
        SizedBox(height: 15),
        Image.asset(ImagesPath.lastframe),
      ],
    );
  }
}
