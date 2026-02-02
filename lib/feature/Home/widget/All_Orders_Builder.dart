import 'package:flutter/material.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Home/model/order_model.dart';
import 'package:nectar/feature/Home/widget/RecentCard.dart';

class AllOrdersBuilder extends StatelessWidget {
  const AllOrdersBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RecentOrderBuilder(title: 'Exclusive Offer',productList: products,),
        SizedBox(height: 20,),
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('All Orders' , style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,

                ),),
                TextButton(onPressed: (){}, child: Text('See All',style: TextStyle(
                  color: App_Colors.primarycolor,
                  fontWeight: FontWeight.w600,

                ),),),

              ],
            ),
          ],
        ),
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing:10,
            crossAxisSpacing: 10,
            mainAxisExtent: 250,
          ),
          itemBuilder: (context,index) {
            var product = products[index];
            return RecentCard(model:product);
          },
          itemCount: products.length,
        ),
      ],
    );
  }
}
