import 'package:flutter/material.dart';

enum Foodpic {
  menu1(namefood:"สุกี้",image:"assets/images/1.png"),
  menu2(namefood:"สลัดรวม",image:"assets/images/2.png"),
  menu3(namefood:"สเต็กหมู",image:"assets/images/3.png"),
  menu4(namefood:"สเต็กเนื้อ",image:"assets/images/4.png"),
  menu5(namefood:"แฮมเบอร์เกอร์",image:"assets/images/5.png"),
  menu6(namefood:"พิซซ่า",image:"assets/images/6.png"),
  menu7(namefood:"ก๋วยเตี๋ยว",image:"assets/images/7.png");

  const Foodpic({required this.image,required this.namefood});
  final String image;
  final String namefood;
}

enum FoodType {
  ttype1(ty: "ต้ม",color: Colors.blue),
  ttype2(ty: "สุขภาพ",color: Colors.green),
  ttype3(ty: "จานด่วน",color: Colors.orange);

  const FoodType({required this.ty,required this.color});
  final String ty;
  final Color color;
  
}

class Foodmenu {
  Foodmenu({
    required this.name,
    required this.foodtype,
    required this.component,
    required this.price,
    required this.foodpic,
  });

  String name;
  String component;
  int price;
  Foodpic foodpic;
  FoodType foodtype;
}

List<Foodmenu> emp = [
  Foodmenu(
    name: "สุกกี้ผักรวม",
    foodtype: FoodType.ttype1,
    component: "ไข่,ไก่,เกี้ยวกุ้ง,ปูอัด,เบคอน,ผักสด",
    price: 299,
    foodpic: Foodpic.menu1,
  ),
    Foodmenu(
    name: "ต้มจืด",
    foodtype: FoodType.ttype1,
    component: "ผักกาด,เต้าฮู้ไข่,ไก่",
    price: 50,
    foodpic: Foodpic.menu5,
  ),
  Foodmenu(
    name: "สลัดผัก",
    foodtype: FoodType.ttype2,
    component: "แครอท,มะเขือเทศ,ผักรวม",
    price: 159,
    foodpic: Foodpic.menu2,
  ),
    Foodmenu(
    name: "ผัดผัก",
    foodtype: FoodType.ttype2,
    component: "ผักรวม,ไก่",
    price: 40,
    foodpic: Foodpic.menu6,
  ),
  Foodmenu(
    name: "ข้าวผัด",
    foodtype: FoodType.ttype3,
    component: "แครอท,มะเขือเทศ,ผักรวม,ข้าว,ไข่ไก่",
    price: 45,
    foodpic: Foodpic.menu3,
  ),
  Foodmenu(
    name: "ข้าวไข่เจียว",
    foodtype: FoodType.ttype3,
    component: "ข้าว,ไข่ไก่",
    price: 30,
    foodpic: Foodpic.menu4,
  ),
];