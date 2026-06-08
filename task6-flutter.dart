import 'package:flutter/material.dart';

class Task6Flutter extends StatelessWidget {
  const Task6Flutter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Card"),
        backgroundColor: Colors.amberAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Card(
          color: const Color.fromARGB(255, 106, 126, 136),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  child: Image.network(
                    height: 180,
                    width: 140,
                    fit: BoxFit.fill,

                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjtHioeP3798yMa6QIJsA3piLZlDdOMuA17Q&s",
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(11.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Text(
                          "Jack Sparrow",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          "Jack Sparrow is great actor he has been done fabeluous work in film industry",
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 30,
                            width: 120,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 215, 210, 210),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                "Follow",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),

                          Container(
                            height: 30,
                            width: 120,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 215, 210, 210),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                "Contacr Info",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Column(
              //   mainAxisSize: MainAxisSize.min,
              //   // crossAxisAlignment: CrossAxisAlignment.start,
              //   // textDirection: TextDirection.ltr,
              //   children: [
              //     Padding(
              //       padding: const EdgeInsets.only(left: 10, top: 8, bottom: 8),
              //       child: Text(
              //         "Jack Sparrow",
              //         style: TextStyle(
              //           fontSize: 25,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //     ),
              //     Icon(Icons.add, color: Colors.green),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
