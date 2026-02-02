import 'package:flutter/material.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Home/model/order_model.dart';

class Searchscreen extends StatelessWidget {
  const Searchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title:Text('Find Products',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20,20 , 20, 0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: App_Colors.grey2,

                ),
                child:TextFormField(
                  decoration: InputDecoration(
                      hintText: 'Search Store',
                      prefixIcon: Icon(Icons.search),
                      fillColor: App_Colors.grey2,
                      filled: true,
                      border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      )
                  ),
                ),
              ) ,
              SizedBox(height: 20,),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    mainAxisExtent: 190,

                  ),
                  itemCount: model.length,
                  itemBuilder:(context,index)
                  {
                    var card= model[index];
                    return CardV(model: card);
                  }
              ),
            ],
          ),

        ),
      ),
    );
  }
}
class CardV extends StatelessWidget {
  const CardV({super.key, required this.model});

  final FindModel model;

  @override
  Widget build(BuildContext context) {
    return Container(width: 200,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: model.color,
        border: Border.all(color: model.borderColor ,width: 2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: Image.asset(model.image, width: 100,)),
          SizedBox(height: 10,),
          Text(model.name,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600 ,),),
          SizedBox(height: 5,),

        ],
      ),

    );
  }
}