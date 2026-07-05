import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:restaurantappui/button.dart';
import 'package:restaurantappui/constants.dart';
import 'package:restaurantappui/widgetfunctions.dart';
import 'package:slide_to_act/slide_to_act.dart';

class ProductPage extends StatefulWidget {
  final Map<String, dynamic> productData;

  const ProductPage({Key? key, required this.productData}) : super(key: key);

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final GlobalKey<SlideActionState> _buttonKey =
      GlobalKey<SlideActionState>();

  bool addedToCart = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      // IMAGE SECTION
                      Container(
                        height: constraints.maxHeight * 0.40,
                        child: Stack(
                          children: [
                            Container(
                              color: const Color(0xffE2F3D4),
                              child: Center(
                                child: Image.asset(
                                  "assets/images/${widget.productData['image']}",
                                  width: constraints.maxWidth * 0.5,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              left: 10,
                              child: SquareIconButton(
                                icon: Icons.arrow_back_ios,
                                width: 50,
                                onPressed: () => Navigator.pop(context),
                                buttonColor: Colors.orange.shade100,
                                iconColor: Colors.orange,
                              ),
                            )
                          ],
                        ),
                      ),

                      addVerticalSpace(10),

                      // DETAILS SECTION
                      Container(
                        color: Colors.grey.shade50,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.productData['name'],
                                      style: textTheme.headlineSmall,
                                    ),
                                    addVerticalSpace(5),
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on,
                                            color: Colors.red, size: 15),
                                        Text(
                                          widget.productData['rest'],
                                          style: textTheme.bodyMedium!
                                              .copyWith(color: COLOR_GREY),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                                Text(
                                  "\$${widget.productData['price']}",
                                  style: textTheme.headlineSmall!
                                      .copyWith(color: COLOR_ORANGE),
                                ),
                              ],
                            ),

                            addVerticalSpace(20),
                            const Divider(),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.star,
                                        color: Colors.orange, size: 15),
                                    Text(widget.productData['rating'],
                                        style: textTheme.bodyMedium),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.access_time,
                                        color: Colors.red, size: 15),
                                    Text(" 18 mins",
                                        style: textTheme.bodyMedium),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        color: Colors.green, size: 15),
                                    Text(" 2.3 km",
                                        style: textTheme.bodyMedium),
                                  ],
                                ),
                              ],
                            ),

                            const Divider(),

                            Text("Overview",
                                style: textTheme.headlineSmall),
                            addVerticalSpace(10),

                            Text(
                              "A delicious food item prepared with fresh ingredients and rich flavors.",
                              style: textTheme.bodyMedium!
                                  .copyWith(height: 1.5),
                            ),

                            addVerticalSpace(120),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // FAVORITE BUTTON
                Positioned(
                  top: constraints.maxHeight * 0.35,
                  right: 20,
                  child: InkWell(
                    onTap: () {
                      Fluttertoast.showToast(msg: "Added to Favorite");
                    },
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.2),
                            blurRadius: 10,
                            spreadRadius: 5,
                          )
                        ],
                      ),
                      child: const Icon(Icons.favorite,
                          color: Colors.white, size: 35),
                    ),
                  ),
                ),

                // SLIDE BUTTON
                if (!addedToCart)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: SlideAction(
                        text: "Add to Cart",
                        key: _buttonKey,
                        innerColor: COLOR_GREEN,
                        outerColor: Colors.grey.shade200,
                        sliderButtonIcon: const Icon(
                          Icons.shopping_bag,
                          color: Colors.white,
                        ),
                        onSubmit: () {
                          Future.delayed(const Duration(seconds: 1), () {
                            setState(() {
                              addedToCart = true;
                            });
                          });
                        },
                      ),
                    ),
                  )
              ],
            );
          },
        ),
      ),
    );
  }
}