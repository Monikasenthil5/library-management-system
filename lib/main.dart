import 'package:flutter/material.dart';   
import 'package:firebase_core/firebase_core.dart';  
import 'home.dart';  
import 'login.dart';  
import 'admin.dart';  
import 'about.dart';  
import 'book.dart';  
import 'event.dart';  
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: FirebaseOptions(
    apiKey: "api_key", 
    appId: "app_id", 
    messagingSenderId: "sender_id", 
    projectId: "project id" )
);
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  // Removes the debug tag
      initialRoute: '/home',  // Set homepage as the initial route
      routes: {
        '/login': (context) =>  LoginPage(),  // Route to Login Page
        '/home': (context) => const HomePage(),    // Route to Home Page
        '/admin': (context) => const AdminHomePage(),  // Route to Admin Page
        '/about': (context) => const Aboutpage(),  // Route to About Page
        '/book': (context) => const BooksPage(),   // Route to Book Details Page
      },
    );
  }
}
