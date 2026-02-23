//////////////////////////////////////////////////
///
/// Hassan Shah | CS-270
/// 
/// PantryApp Login Page
///
/////////////////////////////////////////////////


import 'dart:convert';                  // Allows Encoding and Decoding in JSON
import 'package:flutter/material.dart'; // Imports the material packages for widgets
import 'package:foodpantry/pages/empage.dart';  // Connecting Employee Page
import 'package:http/http.dart' as http;        // Allows making of http requests
import 'package:fluttertoast/fluttertoast.dart'; // Allows making of Alerts, for example, database reset not possible
import 'package:foodpantry/mainog.dart'; // Connecting the main Student page

class LoginPage extends StatefulWidget {
  // Makes a EmployeePage class that is a stateful widget, which means that it can change by user input
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginInfo { // This class is for the login credentials, it consists of username and password
  String username;
  String password;

  LoginInfo({required this.username, this.password = ""});  
}

class LoginPageState extends State<LoginPage> {
  // State of the EmployeePage

  String user = ''; // This will be used to store the username, password, employee boolean, and the usercount
  String psd = '';
  int isEmployee = 0;
  int usercount = -1;
  String passwordinDB = 'initialPlaceholder'; // Initially, the password is just an arbritary string
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();  // These TextEditingControllers are the values that we will be plugging into the text fields on the login page

  void placeholder() {} // Placeholders basically call an empty function when a certain function is pressed

  void login() {
    var headers = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',     // Defines HTTP headers for post request
    };
    var body = jsonEncode(    // Creating the request body by encoding the username and passwords and sending them in as JSON
      <String, String>{
        'user': _controller.value.text,
        'psd': _passwordcontroller.value.text
      },
    );
    http
        .post(Uri.parse('http://10.0.2.2:5000/login'),  // URL to go to
            headers: headers, body: body)               // Components in the request
        .then((r) => {
              setState(() {
                user = _controller.value.text;                // username input
                psd = _passwordcontroller.value.text;         // password input
                var resp = jsonDecode(r.body) as Map<String, dynamic>;  // all the components that will be decoded/sent back
                usercount = resp['user count'];
                passwordinDB = resp['psd'];                     // Send back the user count, psd and employee and save in the variables
                isEmployee = resp['employee'] ?? 0;             // if the employee is null, make it 0                                     (Thank you Pete!)
              })
            });

    if (passwordinDB == _passwordcontroller.text && usercount > 1 && isEmployee == 1) { // If credentials of employee match, go to employee page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => EmployeePage()),
      );
    }

    else if (passwordinDB == _passwordcontroller.text && usercount > 1 && isEmployee != 1) { // If credentials of student match, go to student page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => StudentPage(username: user)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Widget that makes the rest of the body of the page
    return Scaffold(
      appBar: AppBar(
        // AppBar Widget
        title: Text(
          'Whitworth Food Pantry',
          style: TextStyle(color: Colors.white),
        ), // Title, colors and allignment
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Login", style: TextStyle(fontSize: 35, fontWeight: FontWeight.w300),),
            Text(" "),
            Text(" "),
            Text(" "),                          // Adds a little "Login" to fill up the empty space on the login page
            Text(" "),
            Text(" "),
            Text(" "),
            Text(" "),
            Text(" "),
            Text(" "),
            Text(" "),
            Text(" "),
            TextField(
              decoration: const InputDecoration(            // Username Input Field
                labelText: 'Username',
              ),
              controller: _controller,                      // Here's the controller that is passed to the server side
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(            // Password Input Field
                labelText: 'Password',
              ),
              obscureText: true,
              controller: _passwordcontroller,              // Here's the controller that is passed to the server side
            ),
            if (usercount == 1)
              Text('User $user does not exist yet, so we have registered you')
            else if (passwordinDB == _passwordcontroller.text && usercount > 1)
              Text('Welcome! $user'),
            if (passwordinDB == _passwordcontroller.text &&                   
                usercount > 1)                                                        // Conditional statements that determine what to do when certain credentials are returned from the back end
              Text('The passwords match!')
            else if (passwordinDB != _passwordcontroller.text &&
                usercount > 1)
              Text('The passwords dont match! Please try again')
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        // This Padding button will allow the employees to save the changes they made to the pantry
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed:
              login, // Goes to the login page that takes in the credentials in the Text Fields
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: EdgeInsets.symmetric(vertical: 16),
          ),
          child: Text('Login/Register', style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
