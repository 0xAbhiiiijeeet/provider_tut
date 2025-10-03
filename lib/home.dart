import 'package:flutter/material.dart';
import 'package:provider_tut/second.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<int> numbers = [1,2,3,4];

  @override

  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(elevation: 0,),
        body: Center(
            child: Column(
                children: [
                    Text(numbers.last.toString()),
                    Expanded(
                      child: ListView.builder(
                          itemBuilder: (context,index){
                              return Text(numbers[index].toString());
                          },
                          itemCount: numbers.length,
                          
                      ),
                    ),
                    FloatingActionButton(onPressed: (){
                        int last = numbers.last;
                        setState(() {
                          last++;
                        numbers.add(last);
                        });
                    },
                    child: Icon(Icons.add),),
                    ElevatedButton(onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context){
                            return Second(numbers: numbers);
                        }));
                    }, 
                    child: Text("Second"))
                ],
            ),
        ),
    );
  }
}