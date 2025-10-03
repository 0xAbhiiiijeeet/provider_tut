import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_tut/provider/list_provider.dart';
import 'package:provider_tut/provider/second.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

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
                    ElevatedButton(onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context){
                            return Second();
                        }));
                    }, 
                    child: Text("Second"))
                ],
            ),
        ),
    );
  }
}