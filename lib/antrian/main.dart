import 'package:flutter/material.dart';
import 'package:flutter_application_1/antrian/page_konfirmasi.dart';
import 'package:flutter_application_1/antrian/page_menu.dart';
import 'package:flutter_application_1/antrian/page_print_learn.dart';
import 'package:flutter_application_1/antrian/page_tiket.dart';

void main(){
  runApp(Antrian());
}

class Antrian extends StatelessWidget {
  const Antrian({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Antrian Puskesmas',
      home: MenuLayanan(),
      debugShowCheckedModeBanner: false,
    );
  }
}

final Map<String, int> nomorAntrian= {'A':0, 'B':0}; //mapping