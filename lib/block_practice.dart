import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Person person = Person(name: "Arshad", age: 20);
        Person person2 = Person(name: "Arshad", age: 20);

        print(person.hashCode.toString());
        print(person2.hashCode.toDouble());

        print(person == person2);
      }),
    );
  }
}



class Person extends Equatable{
  final String name;
  final int age;

  Person({required this.name, required this.age});
  
  @override
  // TODO: implement props
  List<Object?> get props => [name, age];

}