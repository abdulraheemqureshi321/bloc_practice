

import 'package:bloc/bloc.dart';
import 'package:bloc_practice/bloc/switch_example/switch_event.dart';
import 'package:bloc_practice/bloc/switch_example/switch_state.dart';


class SwitchBloc extends Bloc<SwitchEvent, SwitchState>{
  SwitchBloc(): super(SwitchState()){
    on<EnableOrDisableNotificationEvent>(_enableOrDisableNotification);
    on<SliderEvent>(_slider);
  }


  void _enableOrDisableNotification(EnableOrDisableNotificationEvent event, Emitter<SwitchState> emit){
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }

  void _slider(SliderEvent event , Emitter<SwitchState> emit){
    emit(state.copyWith(slider: event.slider));
  }

}