import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/component/buttons/custom_button.dart';
import 'package:nectar/core/constant/app_images.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Home/model/order_model.dart';

class ProductDetailsScreen extends StatelessWidget{
  const ProductDetailsScreen ({super.key, required this.model});

  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: custom_button(text: 'Add To Basket', onPressed: () {
                showModalBottomSheet(context: context, builder: (context) {
                  return SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(20),
                          topLeft: Radius.circular(20),
                        )
                      ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Checkout' , style: TextStyle(fontWeight: FontWeight.w700,fontSize: 25),),
                                IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: Icon(Icons.close)),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Divider(color:Color(0xffE2E2E2).withValues(alpha: 0.7),),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Delivery' , style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20,color: App_Colors.grey),),
                                Spacer(),
                                Text('Select Method' , style: TextStyle(fontWeight: FontWeight.w700,fontSize: 18),),
                                Icon(Icons.chevron_right)
                              ],
                            ),
                            SizedBox(height: 10,),
                            Divider(color:Color(0xffE2E2E2).withValues(alpha: 0.7),),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Payment' , style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20,color: App_Colors.grey),),
                                Spacer(),
                                Image.asset(AppImages.card,height: 16,width: 20,),
                                Icon(Icons.chevron_right),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Divider(color:Color(0xffE2E2E2).withValues(alpha: 0.7),),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Promo Code' , style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20,color: App_Colors.grey),),
                                Spacer(),
                                Text('Pick discount' , style: TextStyle(fontWeight: FontWeight.w700,fontSize: 18),),
                                Icon(Icons.chevron_right),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Divider(color:Color(0xffE2E2E2).withValues(alpha: 0.7),),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total Cost' , style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20,color: App_Colors.grey),),
                                Spacer(),
                                Text('\$13.97' , style: TextStyle(fontWeight: FontWeight.w700,fontSize: 18),),
                                Icon(Icons.chevron_right),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Divider(color:Color(0xffE2E2E2).withValues(alpha: 0.7),),
                            SizedBox(height: 10,),
                            Align(
                              alignment: Alignment.topLeft,
                              child: RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: App_Colors.grey,
                                    ),
                                    children: [
                                      TextSpan(text: 'By placing an order you agree to our\n',),
                                      TextSpan(
                                          text: 'Terms' ,
                                        style: TextStyle(
                                          color: Colors.black
                                        ),
                                      ),
                                      TextSpan(text: ' And ',),
                                      TextSpan(
                                        text: 'Conditions' ,
                                        style: TextStyle(
                                            color: Colors.black
                                        ),
                                      ),
                                    ]
                                  )
                              ),
                            ),
                           SizedBox(height: 8,),
                            custom_button(text: 'Place Order', onPressed: () {})
                          ],
                          ),
                      ),
                  );
                },
                );
              },
              ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 350,
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xffF2F3F2),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                )
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                         icon: Icon(Icons.arrow_back_ios),
                      ),
                      SvgPicture.asset(AppImages.iconSvg),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Image.asset(AppImages.redapple,width: 300,height: 200,),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 25, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Naturel Red Apple',style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 25,
                          ),),
                          SvgPicture.asset(AppImages.heartIconSvg),
                        ],
                      ),
                      Text('1kg, Price',style: TextStyle(color: App_Colors.grey),),
                      SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.remove,color: App_Colors.grey,),
                              SizedBox(width: 15,),
                              FloatingActionButton(
                                onPressed: () {},
                                heroTag: UniqueKey(),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(
                                    color: Color(0xffE2E2E2),
                                  )
                                ),
                                backgroundColor: Colors.white,
                                child: Text('1',style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20),),
                              ),
                              SizedBox(width: 15,),
                              Icon(Icons.add,color: App_Colors.primarycolor,)
                            ],
                          ),
                          Text('\$4.99',style: TextStyle(fontWeight: FontWeight.w700,fontSize: 20),),
                        ],
                      ),
                      SizedBox(height: 25,),
                      Divider(color: Color(0xffE2E2E2),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Product Detail',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),),
                          Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                      SizedBox(height: 15,),
                      Text('Apples are nutritious. Apples may be good for weight loss. apples may be good for your heart. As part of a healtful and varied diet.',
                      style: TextStyle(color: App_Colors.grey,fontSize: 16,fontWeight: FontWeight.w400),),
                      SizedBox(height: 20,),
                      Divider(color: Color(0xffE2E2E2),),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Nutritions',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),),
                          Row(
                            children: [
                              Image.asset('assets/images/Group 115s.png'),
                              SizedBox(width: 5,),
                              Icon(Icons.chevron_right)
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Divider(color: Color(0xffE2E2E2),),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Review',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),),
                          Row(
                            children: [
                              Image.asset('assets/images/Group 6834.png',),
                              SizedBox(width: 5,),
                              Icon(Icons.chevron_right),
                            ],
                          ),
                        ],
                      ),
                    ],
                  )
              ),
          ],
        ),
      ),
    );
  }
}