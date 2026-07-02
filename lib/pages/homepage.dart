import 'package:flutter/material.dart';
import 'package:my_app/model/productModel.dart';
import 'package:my_app/pages/detailPage.dart';
import 'package:carousel_slider/carousel_slider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

TextEditingController searchController = TextEditingController();
List<Map<String, dynamic>> filteredProducts = Productmodel.products;

List<String> imagesList =[
  "https://cdn.shopify.com/s/files/1/0674/8946/4535/files/Firozi-Bahaara-Set-6-683x1024.jpg?v=1706602203",
  "https://cdn.shopify.com/s/files/1/0674/8946/4535/files/Firozi-Bahaara-Set-6-683x1024.jpg?v=1706602203",
  "https://cdn.shopify.com/s/files/1/0674/8946/4535/files/Firozi-Bahaara-Set-6-683x1024.jpg?v=1706602203"
];

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    void searchProduct(String query) {
      setState(() {
        if(query.isEmpty){
          filteredProducts =Productmodel.products;
        }else{
          filteredProducts = Productmodel.products
              .where(
                (product) => product['name'].toString().toLowerCase().contains(
              query.toLowerCase(),
            ),
          )
              .toList();
        }
      });
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: searchController,
                onChanged: searchProduct,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  hintText: "Search here..",
                  suffixIcon: IconButton(
                    onPressed: () {
                      searchProduct(searchController.text);
                    },
                    icon: Icon(Icons.search),
                  ),
                ),
              ),

              SizedBox(height: 5),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if(searchController.text.isEmpty)
                      CarouselSlider(
                        options: CarouselOptions(
                          height: 200,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          autoPlayInterval: Duration(seconds: 3),
                          viewportFraction: 0.9
                        ),
                        items: imagesList.map((images){
                          return Builder(
                            builder: (BuildContext context){
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: AspectRatio(
                                  aspectRatio: 16/9,
                                  child: Image.network(images,
                                  fit: BoxFit.cover,),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ),

                      if(searchController.text.isEmpty)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Text(
                          "Products",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        trailing: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.secondary,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(3),
                            child: Icon(Icons.arrow_forward),
                          ),
                        ),
                      ),

                      SizedBox(height: 6),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 0.75,
                        ),

                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          final items = filteredProducts[index];

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>Detailpage(productDetail: items)));
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      16,
                                    ),
                                    child: AspectRatio(
                                      aspectRatio: 16 /12,
                                      child: Image.network(
                                        items['image'],
                                        height: 140,
                                        // width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 4),

                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          items['name'],
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        SizedBox(height: 4),

                                        Row(
                                          children: [
                                            Icon(Icons.star, color: Colors.amber),

                                            SizedBox(width: 4),

                                            Text(
                                              items['rating'].toString(),
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 4),

                                        Text(
                                          items['price'],
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
