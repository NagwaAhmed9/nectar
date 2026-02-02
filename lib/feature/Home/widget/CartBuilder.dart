import 'package:flutter/material.dart';
import 'package:nectar/core/utils/app_color.dart';
import 'package:nectar/feature/Home/model/order_model.dart';

class ProductInfoColumn extends StatefulWidget {
  final ProductModel product;
  final IconData icon;
  final bool showButton;

  const ProductInfoColumn({super.key,required this.product,required this.icon,this.showButton=false});

  @override
  State<ProductInfoColumn> createState() => _ProductInfoColumnState();
}

class _ProductInfoColumnState extends State<ProductInfoColumn> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(widget.product.image,alignment: Alignment.topLeft,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.product.name,
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            Row(
              children: [
                Text(
                  widget.product.quantity,
                  style: TextStyle(color: App_Colors.grey),
                ),
                Text(
                  ' ,Price',
                  style: TextStyle(color: App_Colors.grey),
                ),
              ],
            ),
            SizedBox(height: 10),
            if (widget.showButton)
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        counter--;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: App_Colors.grey),
                      padding: EdgeInsets.all(1),
                      minimumSize: Size(40, 40),
                    ),
                    child: Icon(Icons.remove, color: App_Colors.grey),
                  ),
                  SizedBox(
                    width: 30,
                    child: Center(
                      child: Text(
                        '$counter',
                        style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        counter++;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: App_Colors.grey),
                      padding: EdgeInsets.all(1),
                      minimumSize: Size(40, 40),
                    ),
                    child: Icon(Icons.add, color: App_Colors.primarycolor),
                  ),
                  SizedBox(height: 40),
                ],
              ),
          ],
        ),
        widget.showButton
            ? Column(
          children: [
            Icon(widget.icon, color: App_Colors.grey),
            SizedBox(height: 35),
            Text(
              widget.product.price,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
          ],
        )
            : Row(
          textDirection: TextDirection.rtl,
          children: [
            Icon(widget.icon, color: Colors.black),
            SizedBox(width: 5),
            Text(
              widget.product.price,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
          ],
        ),
      ],
    );
  }
}