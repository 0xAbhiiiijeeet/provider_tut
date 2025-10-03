import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:provider_tut/provider/list_provider.dart';

class Second extends StatefulWidget {
  const Second({super.key});

  @override
  State<Second> createState() => _SecondState();
}

class _SecondState extends State<Second> {
  @override
  Widget build(BuildContext context) {
    final num = context.watch<ListProvider>();
    return  Scaffold(
        appBar: AppBar(elevation: 0,),
        body: Center(
            child: Column(
                children: [
                    Text(num.numbers.last.toString()),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                          itemBuilder: (context,index){
                              return Text(num.numbers[index].toString());
                          },
                          itemCount: num.numbers.length,
                          
                      ),
                    ),
                    FloatingActionButton(onPressed: (){
                        context.read<ListProvider>().add();
                    },
                    child: Icon(Icons.add),),
                ],
            ),
        ),
    );
  }
}