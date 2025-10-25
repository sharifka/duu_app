// ignore_for_file: prefer_const_constructors

import 'package:daarul_uluum_update_app/providers/connectivity.dart';
import 'package:daarul_uluum_update_app/widgets/custom_webview.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ConnectivityPorvider>(context, listen: false).startMonitoring();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Color(0xff4E1DFF),
      //   title: Text('ISHU Portal'),
      // ),
      body: SafeArea(child: customWebview()),
    );
  }
}
//802210