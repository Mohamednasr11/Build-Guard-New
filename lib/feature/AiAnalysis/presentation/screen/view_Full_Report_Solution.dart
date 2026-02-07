import 'package:flutter/material.dart';

class ViewfullreportSolution extends StatelessWidget {
  const ViewfullreportSolution({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("data"),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios,
            color: Colors.black,),
          ),
        ),
        body: Column(children: [
            
      ],
        ),
      ),
    );
  }
}
