//////////////////////////////////////////////////
///
/// Hassan Shah | CS-270
/// 
/// PantryApp Employee Page
///
/////////////////////////////////////////////////

import 'package:flutter/material.dart'; // Imports the material packages for widgets 
import 'package:foodpantry/mainog.dart'; // Connects the Student Page

class EmployeePage extends StatefulWidget { // Makes a EmployeePage class that is a stateful widget, which means that it can change by user input  
  const EmployeePage({super.key});

  @override
  EmployeePageState createState() => EmployeePageState(); 
}

class Item { // // Item class to implement the item names and item counts, I added in the imagePath too to display images later on
  String name;
  int count;
  String imagePath;

  Item({required this.name, this.count = 0, required this.imagePath});
}

class EmployeePageState extends State<EmployeePage> {       // State of the EmployeePage
  List<Item> items = [                                                                    // All the items and their respective image URLs
    Item(name: 'Rice', imagePath: 'https://www.realsimple.com/thmb/uVGcBOpcOJBCEbs4WRx8fmeoFxM=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/507936866_6136178378001_6129561006001-vs-03eda158973046dcbab360b0a1644f71.jpg'),
    Item(name: 'Chicken', imagePath: 'https://www.tasteofhome.com/wp-content/uploads/2019/04/raw-chicken-shutterstock_437047696.jpg?fit=700%2C700'),
    Item(name: 'Eggs', imagePath:'https://bakerpedia.com/wp-content/uploads/2020/03/Egg_baking-ingredients-e1584136402126.jpg'),
    Item(name: 'Canned Beans', imagePath:'https://i5.walmartimages.com/seo/Bush-s-Red-Beans-Plant-Based-Protein-Canned-Beans-16-oz_4b1e47ac-ccd9-4a1a-9d2d-f288fb854efb.93d689c53a227e0c79673b966e02d838.jpeg'),
    Item(name: 'Water', imagePath: 'https://madhuram.us/wp-content/uploads/2022/07/Bottle-Water-500ml.jpg'),
    Item(name: 'Ramen', imagePath: 'https://images.freshop.ncrcloud.com/00041789002113/19f5acea5a50443a2fe08f318dafb324_large.png'),
    Item(name: 'Cup Noodles', imagePath: 'https://sunrisemart.com/cdn/shop/products/cupnoodle_26cd4129-3a12-4dd3-adbc-982e43d5811c_750x.png?v=1637799249'),                              // Items in the List so far are the available pantry items
    Item(name: 'Canned Tuna', imagePath: 'https://irvingcares.org/wp-content/uploads/canned-tuna-web.jpg'),
    Item(name: 'Bagel', imagePath: 'https://www.theperfectloaf.com/wp-content/uploads/2020/06/theperfectloaf-sourdough-bagel-title-2.jpg'),
    Item(name: 'Apple', imagePath: 'https://static.vecteezy.com/system/resources/thumbnails/016/940/260/small_2x/apple-fruit-isolated-on-white-background-photo.jpg'),
    Item(name: 'Hummus', imagePath: 'https://tastythriftytimely.com/wp-content/uploads/2023/01/5-Minute-Creamy-Hummus-Featured.jpg'),
    Item(name: 'Toothpaste', imagePath: 'https://m.media-amazon.com/images/I/61ArbxErj0L.jpg'),
    Item(name: 'Toothbrush', imagePath:'https://madebyradius.com/cdn/shop/products/Totz-blue-unpackaged-angeld-dropshadow-web.jpg?v=1633103383'),
    Item(name: 'Shaving Cream', imagePath: 'https://m.media-amazon.com/images/I/614OyD6y7CL.jpg'),
    Item(name: 'Shaving Razor', imagePath: 'https://apshaveco.com/cdn/shop/products/PENNYSHAVERMAIN.jpg?v=1630248128'),
    Item(name: 'Sunscreen', imagePath: 'https://pyxis.nymag.com/v1/imgs/79d/bde/42559a184d3e81b5b1a52fcf62e725d8f2.jpg'),
  ];

  void addItem(String name, int count, String imagePath) {
    setState(() {
      items.add(Item(name: name, count: count, imagePath: imagePath));    // Adding an Item logic, we can add images too, but I couldn't figure that out
    });
  }


  void deleteItem(Item item) {                    // Deleteing Items logic
    setState(() {
      items.remove(item);
    });
  }

  void placeholder() {
  }

  @override
  Widget build(BuildContext context) {      // Widget that makes the rest of the body of the page
    return Scaffold(
      appBar: AppBar( // AppBar Widget
        title: Text('Pantry Inventory', style: TextStyle(color: Colors.white),), // Title, colors and allignment
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];    // Similar to main.dart, we are making a list of all the items and printing them out on the body of the app
          return ListTile(
            leading: Image.network(
              item.imagePath, width: 50, height: 50, fit: BoxFit.cover,         // I added the size of the images, so they can fit
              ),
            title: Text(item.name),
            trailing: SizedBox(
              width: 70,
              child: Row( // In a row form
                children: [
                  Expanded(
                    child: TextFormField( // Form field allows the employee to enter the current stock number
                      initialValue: item.count.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(border: InputBorder.none),
                      onChanged: (value) {
                        setState(() {
                          item.count = int.tryParse(value) ?? 0; // If the item.count is null, it returns 0
                        });
                      },
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red), // Delete Item Button
                    onPressed: () => deleteItem(item),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton( // This button is empty so far, but when clicked, it will add an item to the list and also to the database with the item count initially as 0
        backgroundColor: Colors.red,
        onPressed: placeholder,
        child: Icon(Icons.add, color: Colors.white,),
      ),
      bottomNavigationBar: Padding(               // This Padding button will allow the employees to save the changes (to the database) they made to the pantry
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: placeholder,                     // calls an empty function for dummy buttons
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: EdgeInsets.symmetric(vertical: 16),
          ),
          child: Text('Save Changes', style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}