


import 'package:bloc/bloc.dart';
import 'package:bloc_practice/bloc/favourite_app/favourite_app_event.dart';
import 'package:bloc_practice/bloc/favourite_app/favourite_app_states.dart';
import 'package:bloc_practice/model/favourite_items.dart';
import 'package:bloc_practice/repository/favourite_repository.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteAppStates>{

  List<FavouriteItemsModel> favouriteList = [];
  List<FavouriteItemsModel> temFavouriteList = [];
  FavouriteRepository favouriteRepository;

  FavouriteBloc(this.favouriteRepository) :super(FavouriteAppStates()){
    on<FetchFavouriteList>(fetchList);
    on<FavouriteItem>(favouriteItem);
    on<SelectItem>(selectItem);
    on<UnSelectItem>(unSelectItem);
    on<DeleteItem>(deleteItem);
  }

  void fetchList(FetchFavouriteList event , Emitter<FavouriteAppStates> emit)async{
    favouriteList =await favouriteRepository.fetchItem();
    emit(state.copyWith(favouriteItemList: List.from(favouriteList), listStatus: ListStatus.success));
  }

  void favouriteItem(FavouriteItem event , Emitter<FavouriteAppStates> emit)async{
    final index = favouriteList.indexWhere((element) => element.id == event.item.id);
    if(event.item.isFavourite){
      if(temFavouriteList.contains(favouriteList[index])){
        temFavouriteList.remove(favouriteList[index]);
        temFavouriteList.add(event.item);
      }
    }
    else{
      if(temFavouriteList.contains(favouriteList[index])){
        temFavouriteList.remove(favouriteList[index]);
        temFavouriteList.add(event.item);
      }
    }
    favouriteList[index] = event.item;
    emit(state.copyWith(favouriteItemList: List.from(favouriteList), temFavouriteItemList: List.from(temFavouriteList)));
   }

   void selectItem(SelectItem event, Emitter<FavouriteAppStates> emit){
    temFavouriteList.add(event.item);
    emit(state.copyWith(temFavouriteItemList: List.from(temFavouriteList)));
   }

   void unSelectItem(UnSelectItem event, Emitter<FavouriteAppStates> emit){
    temFavouriteList.remove(event.item);
    emit(state.copyWith(temFavouriteItemList: List.from(temFavouriteList)));
   }

   void deleteItem(DeleteItem event, Emitter<FavouriteAppStates> emit){
  for(int i = 0; i< temFavouriteList.length; i++){
    favouriteList.remove(temFavouriteList[i]);
  }
  temFavouriteList.clear();
  emit(state.copyWith(favouriteItemList: List.from(favouriteList)));
   }

}