import 'package:flutter/material.dart';

class Detailpage extends StatefulWidget {
  final Map<String,dynamic> productData ;
  const Detailpage({super.key, required this.productData});

  @override
  State<Detailpage> createState() => _DetailpageState();
}

class _DetailpageState extends State<Detailpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          children: [
             Row(
               children: [
                 Expanded(
                   child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
                     child: Image.network(widget.productData['image'],
                      height: 370,
                      width: MediaQuery.of(context).size.width,
                      fit: BoxFit.cover,),
                   ),
                 ),
               ],
             ),
            
            SizedBox(height: 10,),

            Text(widget.productData['name']),

            SizedBox(height: 10,),

            Text(widget.productData['price']),

            Text(widget.productData['rating'].toString())
          ],
        ),
      )),
    );
  }
}