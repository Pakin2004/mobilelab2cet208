import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilelab2cet208/screen/addform.dart';

import '../models/foodmenu.dart';


class item extends StatefulWidget {
  const item({super.key});

  @override
  State<item> createState() => _itemState();
  
}

class _itemState extends State<item> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount:emp.length,
            itemBuilder:(contect,index){
            return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: emp[index].foodtype.color),
            margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 2),
            padding: const EdgeInsets.all(30),
            child: Row( 
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      emp[index].name,
                      //style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      style: GoogleFonts.sriracha(
                        textStyle: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                          )),
                      
                      Text(emp[index].component,
                      style: GoogleFonts.sriracha(
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white))),  
                      Text(
                      "ประเภทอาหาร : ${emp[index].foodtype.ty}",
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                      "ราคา : ${emp[index].price} บาท",
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                  ],
                ),
                Image.asset(
                  emp[index].foodpic.image,
                width: 100,
                height: 100,
                )
              ],
            ),
            );
          }),
        ),
        SizedBox(
          width: 100,
          height: 80,
          child: IconButton(
            icon: const Icon(
              Icons.add,
              size: 40,
              color: Colors.amber,
              ),
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const AddForm()));
              },
            ),
        )
      ],
    );  
  }
} 