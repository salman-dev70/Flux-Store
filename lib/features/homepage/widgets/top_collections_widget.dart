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
        Padding(
          padding: EdgeInsets.only(top: 20.0),
          child: Stack(
            children: [
              // BACKGROUND CONTAINER
              Container(
                height: 171,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFF8F8FA),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              Positioned(
                right: 50,
                top: 25,
                child: CircleAvatar(
                  backgroundColor: const Color.fromARGB(33, 172, 170, 170),
                  radius: 55,
                ),
              ),

              Positioned(
                bottom: 0,
                right: 35,
                child: Image.asset(
                  ImagesPath.firstBan1,
                  width: 119,
                  height: 158,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                left: 20,
                top: 30,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 1,
                      height: 15,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(width: 10),

                    // TEXTS
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          StringResources.sale,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            letterSpacing: 1,
                            fontFamily: 'ProductSans',
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        SizedBox(height: 25),
                        Text(
                          StringResources.beauty,
                          style: TextStyle(
                            color: Color(0xFF777E90),
                            fontSize: 25,
                            height: 1.1,
                            fontFamily: 'ProductSans',
                            fontWeight: FontWeight.w300,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 20),
        Stack(
          children: [
            // BACKGROUND CONTAINER
            Container(
              height: 171,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFFF8F8FA),
                borderRadius: BorderRadius.circular(15),
              ),
            ),

            Positioned(
              right: 50,
              top: 35,
              child: CircleAvatar(
                backgroundColor: const Color.fromARGB(17, 172, 170, 170),
                radius: 55,
              ),
            ),

            Positioned(
              bottom: 0,
              right: 35,
              child: Image.asset(
                ImagesPath.secondBan,
                width: 119,
                height: 158,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              left: 20,
              top: 30,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(width: 1, height: 15, color: Colors.grey.shade400),
                  const SizedBox(width: 10),

                  // TEXTS
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        StringResources.summerCollection,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          letterSpacing: 1,
                          fontFamily: 'ProductSans',
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                      SizedBox(height: 25),
                      Text(
                        StringResources.mostSexy,
                        style: TextStyle(
                          color: Color(0xFF353945),
                          fontSize: 25,
                          height: 1.1,
                          fontFamily: 'ProductSans',
                          fontWeight: FontWeight.w300,
                          //fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 15),

        // Last 2 cards of home page ============
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // LEFT side image
              Stack(
                children: [
                  // BACKGROUND CONTAINER
                  Container(
                    height: 200,
                    width: 170,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(24, 204, 201, 201),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  Positioned(
                    top: 0,
                    left: 0,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        ImagesPath.lastban1,
                        height: 200,

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 45,
                    right: 25,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // TEXTS
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              StringResources.tShirts,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                                letterSpacing: 1,
                                fontFamily: 'ProductSans',
                                fontWeight: FontWeight.w200,
                              ),
                            ),
                            SizedBox(height: 25),
                            Text(
                              StringResources.officeLife,
                              style: TextStyle(
                                color: Color(0xFF1D1F22),
                                fontSize: 17,
                                height: 1.1,
                                fontFamily: 'ProductSans',
                                fontWeight: FontWeight.w300,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // RIGHT side
              Stack(
                children: [
                  // BACKGROUND CONTAINER
                  Container(
                    height: 200,
                    width: 170,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(24, 204, 201, 201),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(
                      ImagesPath.lastban2,
                      // width: 119,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    top: 45,
                    left: 25,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // TEXTS
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              StringResources.dresses,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                                letterSpacing: 1,
                                fontFamily: 'ProductSans',
                                fontWeight: FontWeight.w200,
                              ),
                            ),
                            SizedBox(height: 25),
                            Text(
                              StringResources.elegentDesign,
                              style: TextStyle(
                                color: Color(0xFF1D1F22),
                                fontSize: 17,
                                height: 1.1,
                                fontFamily: 'ProductSans',
                                fontWeight: FontWeight.w300,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
