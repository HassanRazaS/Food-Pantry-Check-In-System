# **Food Pantry Application**

## **Purpose and Goals**

Three Food pantries at Whitworth. Students have no idea where they are and how to use them

Stealing and Overusing of resources is pretty common. Some students take way more than what they need. To prevent this, I made this app that allows each student/client to keep an account of what they are checking out

Efficient Restocking and track of In Demand Items is made possible. Employees do not have to walk over to the pantry, instead they will know how much stock is left and when to re-stock the pantry.


## **Issues and Future Work**

Add Pictures in the Student UI (Done)

You should be able to only increase to the stock level, you should not exceed that

When pressed checkout, you will get a summary of the checked out items with their quantity

Those numbers will be deducted from the database and the employee's side of the application

A change by an employee should affect the student's side and update the database

Add/Delete Item from Employee Side with the Picture

## **How to Run the Application?**

1. Ensure you have Python installed along with the following libraries:
   - `flask`
   - `flask_cors`
   - `psycopg2`
   - `os`

2. Install the required libraries using pip if not already installed:
   ```bash
   pip install flask flask_cors psycopg2 os
   ```

3. Ensure you have Dart and Flutter Installed:
    ```bash
    You would need to install/import the following packages:

   import 'package:flutter/material.dart'; // Imports the material packages for widgets
   import 'package:foodpantry/pages/empage.dart';  // Connecting Employee Page
   import 'package:foodpantry/pages/loginpage.dart'; // Connecting the login page
   import 'dart:convert';  // Allows Encoding and Decoding in JSON
   import 'package:http/http.dart' as http;  // Allows making of http requests
   import 'package:fluttertoast/fluttertoast.dart'; // Allows making of Alerts, for example, database reset not possible

    ```

4. Ensure you have Android Studio Installed for the best performance:
    ```bash
    
    You would also need to set up the Android Studio Environment and install Plugins for Dart and Flutter

    ```

5. Ensure you have pgAdmin4 and PostgreSQL installed for the database queries:
    ```bash
    
    To connect the database with the server, use the .env file, and rename the credentials with respect to your own database credentials

    To add a employee to the database (the only way), run the following query in Postgres Query Tool after you reset the Database using the Web Server:

    insert into public."user" (login,employee) values ('ptucker',1);



    ```

6. Run the Front End mainOG.dart using the following command:
    ```bash
    flutter run mainog.dart

    OR

    Use the Android Studio
    ```

7. Run the Web Server using the following command:
    ```bash
    python main.py
    ```
