import 'package:flutter/material.dart';

class SecondPage extends StatefulWidget {
  @override
  _SecondPageState createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  List<double> progress = [0.2, 0.4, 0.6, 0.8];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: Text("SEARCH FILTER"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.teal[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        InkWell(
                          onTap: () {},
                          child: Text(
                            "Lorem ipsum 0${index + 1}",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal[700],
                            ),
                          ),
                        ),

                        SizedBox(height: 5),
                        Text(
                          "Lorem ipsum dolor sit amet adipiscing elit, sed diam nonummy nibh euismod",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                        ),

                        SizedBox(height: 15),
                        Row(
                          children: [
                            Icon(Icons.attach_money,
                                color: Colors.teal, size: 20),
                            SizedBox(width: 8),

                            Expanded(
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final fullWidth = constraints.maxWidth;
                                  return Stack(
                                    children: [
                                      Container(
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                      ),
                                      Container(
                                        height: 6,
                                        width: fullWidth * progress[index],
                                        decoration: BoxDecoration(
                                          color: Colors.teal,
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ],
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
    );
  }
}