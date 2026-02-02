import 'package:flutter/material.dart';
import 'package:nectar/component/buttons/custom_button.dart';
import 'package:nectar/feature/Home/model/order_model.dart';
import 'package:nectar/feature/Home/widget/CartBuilder.dart';

class Cartscreen extends StatefulWidget {
  const Cartscreen({super.key});

  @override
  State<Cartscreen> createState() => _CartscreenState();
}

class _CartscreenState extends State<Cartscreen> {
  int counter=1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title:Text('My Cart',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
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
                  itemCount: products3.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        ProductInfoColumn(product: products3[index],
                          icon: Icons.close,
                          showButton: true,
                        ),
                        SizedBox(height: 20,),
                        Divider(color:Color(0xffE2E2E2).withValues(alpha: 0.7)),
                        SizedBox(height: 20,),
                      ]
                    );
                  },
                ),
              ),
            custom_button(text: 'Go to Checkout', onPressed: () {}
            ,),
            SizedBox(height: 25,)
          ],
        ),
      ),

    );
  }
}


