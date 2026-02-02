import 'package:flutter/cupertino.dart';
import 'package:nectar/core/constant/app_images.dart';

class ProductModel {

  final String name;
  final String image;
  final String price;
  final String quantity;

  ProductModel({required this.name, required this.image, required this.price, required this.quantity});

}
class FindModel {

  final String name;
  final String image;
  final Color color;
  final Color borderColor;

 FindModel({required this.name, required this.image, required this.color,required this.borderColor});

}
List <FindModel> model = [
  FindModel(
      name: 'Fresh Fruits & Vegetable',
      image: 'assets/images/vegetables.png',
      color: Color(0xffeef7f1) ,
    borderColor: Color(0xff92cda7),
  ),
  FindModel(
    name: 'Cooking Oil & Ghee',
    image: 'assets/images/Group 6835.png',
    color: Color(0xfffef6ed),
    borderColor: Color(0xfffbcb98),
  ),
  FindModel(
    name: 'Meat & Fish',
    image: 'assets/images/pngfuel 9.png',
    color: Color(0xfffde8e4),
    borderColor: Color(0xfff9beb1),
  ),
  FindModel(
    name: 'Bakery & Snacks',
    image: 'assets/images/pngfuel 66.png',
    color: Color(0xfff4ebf7),
    borderColor: Color(0xffdbbfe6),
  ),
  FindModel(
    name: 'Dairy & Eggs',
    image: 'assets/images/pngfuel.png',
    color: Color(0xfffff8e5),
    borderColor: Color(0xfffeecb4),
  ),
  FindModel(
    name: 'Beverages',
    image: 'assets/images/pngfuel 666.png',
    color: Color(0xffedf7fc),
    borderColor: Color(0xffc5e5f7)
  ),
  FindModel(
    name: 'Bakery & Snacks',
    image: 'assets/images/pngfuel 66.png',
    color: Color(0xfff4ebf7),
    borderColor: Color(0xffdbbfe6),
  ),
  FindModel(
    name: 'Meat & Fish',
    image: 'assets/images/pngfuel 9.png',
    color: Color(0xfffde8e4),
    borderColor: Color(0xfff9beb1),
  ),
];
List <ProductModel> products = [
  ProductModel(
      name: 'Organic Bananas',
      image: 'assets/images/banana.png',
      price: '\$4.99',
      quantity: '7pcs'
  ),
  ProductModel(
      name: 'Red Apple',
      image: 'assets/images/pngfuel 1.png',
      price: '\$4.99',
      quantity: '1Kg'
  ),
];
List <ProductModel> products2 = [
  ProductModel(
      name: 'Bell Pepper Red',
      image: AppImages.pepper,
      price: '\$4.99',
      quantity: '1kg'
  ),
  ProductModel(
      name: 'Ginger',
      image: AppImages.ginger ,
      price: '\$4.99',
      quantity: '250gm'
  ),
];
List <ProductModel> products3 = [
  ProductModel(
      name: 'Bell Pepper Red',
      image: AppImages.pepper,
      price: '\$4.99',
      quantity: '1kg'
  ),
  ProductModel(
      name: 'Egg Chicken Red',
      image: AppImages.egg ,
      price: '\$1.99',
      quantity: '4pcs'
  ),
  ProductModel(
      name: 'Organic Bananas',
      image: 'assets/images/banana.png',
      price: '\$3.00',
      quantity: '12kg'
  ),
  ProductModel(
      name: 'Ginger',
      image: AppImages.ginger ,
      price: '\$2.99',
      quantity: '250gm'
  ),
];
List <ProductModel> products4 = [
  ProductModel(
      name: 'Sprite Can',
      image: AppImages.sprite,
      price: '\$1.50',
      quantity: '325ml'
  ),
  ProductModel(
      name: 'Diet Coke',
      image: AppImages.diet ,
      price: '\$1.99',
      quantity: '355ml'
  ),
  ProductModel(
      name: 'Apple & Grape Juice',
      image: AppImages.ajuice,
      price: '\$15.50',
      quantity: '2L'
  ),
  ProductModel(
      name: 'Coca Cola Can',
      image: AppImages.can ,
      price: '\$4.99',
      quantity: '325ml'
  ),
  ProductModel(
      name: 'Pepsi Can',
      image: AppImages.pepsi ,
      price: '\$4.99',
      quantity: '330ml'
  ),
];
