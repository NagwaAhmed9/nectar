import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nectar/core/utils/app_color.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 70, 20, 10),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.person_2_rounded,size: 50,),
                  SizedBox(width: 20,),
                  Column(
                    children: [
                      Row(
                        children: [
                          Text('Nagwa Ahmed', style: TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 18),),
                          SizedBox(width: 30,),
                          Icon(Icons.edit,color: App_Colors.primarycolor,)
                        ],
                      ),
                      Text('nagwaahmed@gmail.com',
                        style: TextStyle(color: App_Colors.grey),),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 8,),
              Divider(color: Color(0xffE2E2E2).withValues(alpha: 0.7),),
              SizedBox(height: 15,),
              buildRow(title: 'Orders', icon: 'assets/images/Orders icon.svg'),
              buildRow(title: 'My Details', icon: 'assets/images/My Details icon.svg'),
              buildRow(title: 'Delivery Address', icon: 'assets/images/Delivery address.svg'),
              buildRow(title: 'Payment Methods', icon: 'assets/images/Vector icon.svg'),
              buildRow(title: 'Promo Cord', icon: 'assets/images/Promo Cord icon.svg'),
              buildRow(title: 'Promo Cord', icon: 'assets/images/Promo Cord icon.svg'),
              buildRow(title: 'Notifications', icon: 'assets/images/Bell icon.svg'),
              buildRow(title: 'Help', icon: 'assets/images/help icon.svg'),
              buildRow(title: 'About', icon: 'assets/images/about icon.svg'),
                  SizedBox(
                      width: double.infinity ,
                      height: 60,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: App_Colors.grey2,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(19)
                              )
                          ),
                          onPressed: () {} ,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.logout,color: App_Colors.primarycolor,),
                              SizedBox(width: 10,),
                              Text('Log Out' ,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                  color: App_Colors.primarycolor,
                                ),
                              ),
                            ],
                          )
                      )
                  ),
                ],
          ),
        ),
      ),
    );
  }

Column buildRow({
    required String icon,
    required String title,}) {
    return Column(
      children: [
        Row(
                children: [
                  SvgPicture.asset(icon),
                  SizedBox(width: 20,),
                  Text(title,style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20),),
                  Spacer(),
                  Icon(Icons.chevron_right),
                ],
              ),
        SizedBox(height: 10,),
        Divider(color: Color(0xffE2E2E2).withValues(alpha: 0.7),),
        SizedBox(height: 10,),
      ],
    );
  }
}