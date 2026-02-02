import 'package:flutter/material.dart';
import 'package:nectar/core/extension/navigation.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Home/model/order_model.dart';
import 'package:nectar/feature/details/product_details.dart';


class RecentOrderBuilder extends StatelessWidget {
  const RecentOrderBuilder({
    super.key,
    required this.title,
    required this.productList,
  });

  final String title;
  final List<ProductModel>productList;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title , style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),),
            TextButton(onPressed: (){}, child: Text('See All',style: TextStyle(
              color: App_Colors.primarycolor,
              fontWeight: FontWeight.w600,
            ),)),
          ],
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 270,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context,index) {
                var product = productList[index];
                return RecentCard(model:product);
              },
              separatorBuilder: (context,index){
                return SizedBox(width: 10,);
              },
              itemCount:productList.length ),
        ),
      ],
    );
  }
}

class RecentCard extends StatelessWidget {
  const RecentCard({super.key, required this.model});

  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:() {
        pushTo(context, ProductDetailsScreen(model: model,));
      },
      child: Container(width: 200,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: Border.all(color: App_Colors.grey),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Image.asset(model.image, width: 150,)),
            SizedBox(height: 15,),
            Text(model.name,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600 ,),),
            SizedBox(height: 5,),
            Text(model.quantity ,style: TextStyle(color: App_Colors.grey),),
            SizedBox(height: 15,),
            Row(
              children: [
                Expanded(child: Text(model.price,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600,),)),
                FloatingActionButton(onPressed: () {},
                  heroTag: UniqueKey(),
                  mini: true,
                  elevation: 0,
                  backgroundColor: App_Colors.primarycolor,
                  child: Icon(Icons.add,color: Colors.white,),
                ),
      
              ],
            )
          ],
        ),
      
      ),
    );
  }
}