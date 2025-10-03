import 'package:flutter/material.dart';

class Second extends StatefulWidget {
  final List<int>numbers;
  const Second({super.key, required this.numbers,});

  @override
  State<Second> createState() => _SecondState();
}

class _SecondState extends State<Second> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(elevation: 0,),
        body: Center(
            child: Column(
                children: [
                     Text(widget.numbers.last.toString()),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                          itemBuilder: (context,index){
                              return Text(widget.numbers[index].toString());
                          },
                          itemCount: widget.numbers.length,
                          
                      ),
                    ),
                     FloatingActionButton(onPressed: (){
                        int last = widget.numbers.last;
                        setState(() {
                          last++;
                        widget.numbers.add(last);
                        });
                    },
                    child: Icon(Icons.add),)
                ],
            ),
        ),
    );
  }
}