

import 'package:bloc_practice/bloc/switch_example/switch_bloc.dart';
import 'package:bloc_practice/bloc/switch_example/switch_event.dart';
import 'package:bloc_practice/bloc/switch_example/switch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchExampleScreen extends StatelessWidget {
  const SwitchExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Switch Example Screen"),
      ),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Notifications'),
              BlocBuilder<SwitchBloc, SwitchState>(
                buildWhen: (previous, current) => previous.isSwitch != current.isSwitch,
                builder: (context, state){
                print('build switch');
                return Switch(value: state.isSwitch, onChanged: (value){
                context.read<SwitchBloc>().add(EnableOrDisableNotificationEvent());
              });
              }),
            ],
          ),
          SizedBox(height: 20.0,),
          BlocBuilder<SwitchBloc, SwitchState>(
            buildWhen: (previous, current) => previous.slider != current.slider,
            builder: (context, state){
            print('build container');
            return Container(
            height: 200,
            color: Colors.red.withOpacity(state.slider),
          );
          }),
          SizedBox(height: 20.0,),
          BlocBuilder<SwitchBloc, SwitchState>(
             buildWhen: (previous, current) => previous.slider != current.slider,
            builder: (context, state){
            print('build slider');
            return Slider(value: state.slider, onChanged: (value){
              context.read<SwitchBloc>().add(SliderEvent(slider: value));
          });
          })
          ],
        ),
      )
    );
  }
}