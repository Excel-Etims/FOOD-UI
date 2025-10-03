import 'package:flutter/material.dart';
import 'package:pior/Auth/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  await Supabase.initialize(
    url: 'https://eammbupooezydaiyohxr.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVhbW1idXBvb2V6eWRhaXlvaHhyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgwMzEwMzMsImV4cCI6MjA3MzYwNzAzM30.hX-VtVdrVFDtDR8wmp1RC6c-f7Q8U96aS8PL8XBy0R0',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Montserrat'),
      home: AuthGate()
    );
  }
}
