import 'package:flutter/material.dart';
import 'package:nectar/component/buttons/custom_button.dart';
import 'package:nectar/feature/Home/model/order_model.dart';
import 'package:nectar/feature/Home/widget/CartBuilder.dart';

class Favoritescreen extends StatelessWidget {
  const Favoritescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title:Text('Favorite',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20,20 , 20, 0),
        child: Column(
          children: [
            Divider(color: Color(0xffE2E2E2).withValues(alpha: 0.7),),
            SizedBox(height: 15,),
            Expanded(
              child: ListView.builder(
                itemCount: products4.length,
                itemBuilder: (context, index) {
                  return Column(
                      children: [
                        ProductInfoColumn(product: products4[index],
                          icon: Icons.chevron_right,
                          showButton: false,
                        ),
                        SizedBox(height: 20,),
                        Divider(color: Color(0xffE2E2E2).withValues(alpha: 0.7),),
                        SizedBox(height: 20,),
                      ]
                  );
                },
              ),
            ),
            custom_button(text: 'Add All To Cart', onPressed: () {}
              ,),
            SizedBox(height: 25,)
          ],
        ),
      ),
    );
  }
}