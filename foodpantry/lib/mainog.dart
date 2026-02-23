//////////////////////////////////////////////////
///
/// Hassan Shah | CS-270
/// 
/// PantryApp Student Page
///
/////////////////////////////////////////////////

import 'package:flutter/material.dart'; // Imports the material packages for widgets
import 'package:foodpantry/pages/empage.dart';  // Connecting Employee Page
import 'package:foodpantry/pages/loginpage.dart'; // Connecting the login page
import 'dart:convert';  // Allows Encoding and Decoding in JSON
import 'package:http/http.dart' as http;  // Allows making of http requests
import 'package:fluttertoast/fluttertoast.dart'; // Allows making of Alerts, for example, database reset not possible

void main() => runApp(PantryApp());             // Main function that runs the PantryApp

class PantryApp extends StatelessWidget {       // Pantry app is a Stateless Widget, which means that it will not change due to any user input 
  const PantryApp({super.key});

  @override
  Widget build(BuildContext context) {          
    return MaterialApp(
      title: "Whitworth Food",                  // Builds an overall layout and theme for the app
      home: LoginPage(),                        // Determines the page where the app will load up to
      debugShowCheckedModeBanner: false,
    );
  }
}

class Item {                                    // Item class to implement the item names and item counts
  String name;
  int count;
  String imagePath;                             // I added imagePath for image URL as well

  Item({required this.name, this.count = 0, required this.imagePath});
}

class StudentPage extends StatefulWidget {       // Makes a StudentPage class that is a stateful widget, which means that it can change by user input  
  final String username;
  const StudentPage({super.key, required this.username});

  @override
  StudentPageState createState() => StudentPageState();
}

class StudentPageState extends State<StudentPage> { // This is the state of the StudentPage 
  List<Item> items = [
    Item(name: 'Rice', imagePath: 'https://www.realsimple.com/thmb/uVGcBOpcOJBCEbs4WRx8fmeoFxM=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/507936866_6136178378001_6129561006001-vs-03eda158973046dcbab360b0a1644f71.jpg'),
    Item(name: 'Chicken', imagePath: 'https://www.tasteofhome.com/wp-content/uploads/2019/04/raw-chicken-shutterstock_437047696.jpg?fit=700%2C700'),
    Item(name: 'Eggs', imagePath:'https://bakerpedia.com/wp-content/uploads/2020/03/Egg_baking-ingredients-e1584136402126.jpg'),
    Item(name: 'Canned Beans', imagePath:'https://i5.walmartimages.com/seo/Bush-s-Red-Beans-Plant-Based-Protein-Canned-Beans-16-oz_4b1e47ac-ccd9-4a1a-9d2d-f288fb854efb.93d689c53a227e0c79673b966e02d838.jpeg'),
    Item(name: 'Water', imagePath: 'https://madhuram.us/wp-content/uploads/2022/07/Bottle-Water-500ml.jpg'),
    Item(name: 'Ramen', imagePath: 'https://images.freshop.ncrcloud.com/00041789002113/19f5acea5a50443a2fe08f318dafb324_large.png'),
    Item(name: 'Cup Noodles', imagePath: 'https://sunrisemart.com/cdn/shop/products/cupnoodle_26cd4129-3a12-4dd3-adbc-982e43d5811c_750x.png?v=1637799249'),                              // Items in the List so far are the available pantry items
    Item(name: 'Canned Tuna', imagePath: 'https://irvingcares.org/wp-content/uploads/canned-tuna-web.jpg'),                                                                              // and their respective URLs
    Item(name: 'Bagel', imagePath: 'https://www.theperfectloaf.com/wp-content/uploads/2020/06/theperfectloaf-sourdough-bagel-title-2.jpg'),
    Item(name: 'Apple', imagePath: 'https://static.vecteezy.com/system/resources/thumbnails/016/940/260/small_2x/apple-fruit-isolated-on-white-background-photo.jpg'),
    Item(name: 'Hummus', imagePath: 'https://tastythriftytimely.com/wp-content/uploads/2023/01/5-Minute-Creamy-Hummus-Featured.jpg'),
    Item(name: 'Toothpaste', imagePath: 'https://m.media-amazon.com/images/I/61ArbxErj0L.jpg'),
    Item(name: 'Toothbrush', imagePath:'https://madebyradius.com/cdn/shop/products/Totz-blue-unpackaged-angeld-dropshadow-web.jpg?v=1633103383'),
    Item(name: 'Shaving Cream', imagePath: 'https://m.media-amazon.com/images/I/614OyD6y7CL.jpg'),
    Item(name: 'Shaving Razor', imagePath: 'https://apshaveco.com/cdn/shop/products/PENNYSHAVERMAIN.jpg?v=1630248128'),
    Item(name: 'Sunscreen', imagePath: 'https://pyxis.nymag.com/v1/imgs/79d/bde/42559a184d3e81b5b1a52fcf62e725d8f2.jpg'),
  ];

  void incrementItem(Item item) {                   // Item count increment logic
    setState(() {
      item.count++;
    });
  }
  void decrementItem(Item item) {                   // Item count decrement logic but it can't go to negative
    setState(() {
      if (item.count > 0)
      {item.count--;}
    });
  }

  void placeHolder()                                // Placeholder function does nothing, for dummy buttons
  {

  }

  void _resetdb() {                                                         // This link to server resets the database. I have not added this to the application, but I can access it by pasting the link on chrome
      http.get(Uri.parse('http://localhost:5000/resetdb')).then((r) =>
        Fluttertoast.showToast(
            msg: r.body,
            toastLength: Toast.LENGTH_LONG,                                 // If the database resets, a pop up powered by Toast is shown "Reset Successful"
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        )
      ).onError((error, stackTrace) =>
        Fluttertoast.showToast(                                              // If the database reset fails, a pop up powered by Toast is shown with the type of error
            msg: error.toString(),
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0
        )
    );
  }

  @override
  Widget build(BuildContext context) {                        // We are building some more widgets here
    return Scaffold(                                                  // Scaffold is the main body of the page
      appBar: AppBar(                                                         // This is the App Bar, or the header of the app
        title: Text('Welcome! ${widget.username}',style: TextStyle(color: Colors.white), textAlign: TextAlign.center,),
        centerTitle: true,
        backgroundColor: Colors.red,          // Some properties of the AppBar, like color, allignment
        
      ),
      body: ListView.builder(             // ListView is going to lay out all the items on the main body of the app
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];              // we initialize the items array that contains items
          return ListTile(
            leading: Image.network(
              item.imagePath, width: 50, height: 50, fit: BoxFit.cover,
              ),
            title: Text(item.name),               // It goes thru the list and prints out all the items row by row
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_circle_down, color: Colors.red), // Down button decrements the item count when pressed
                  onPressed: () => decrementItem(item),
                ),
                Text(item.count.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),),   // Item Count
                IconButton(
                  icon: Icon(Icons.arrow_circle_up, color: Colors.red), // Up button increments the item count when pressed
                  onPressed: () => incrementItem(item),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Padding( // This padding is a button at the end of the app that stays there
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: placeHolder, // This is a placeholder that means that there will be no action when the button is pressed
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.red,
          ),
          child: Text('Checkout', style: TextStyle(color: Colors.white),),
        ),
      ),
    );
  }
}